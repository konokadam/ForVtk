#include "negative_probe.hpp"
// ForVtk-specific acceptance-test helper. NOT part of the native-style public API.
#include <vtkMultiBlockDataSet.h>
#include <vtkXMLMultiBlockDataWriter.h>
#include <vtkCompositeDataSet.h>
#include <vtkDataObject.h>
#include <vtkDataSet.h>
#include <vtkPolyData.h>
#include <vtkUnstructuredGrid.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkPoints.h>
#include <vtkCellArray.h>
#include <vtkTriangle.h>
#include <vtkDoubleArray.h>
#include <vtkIntArray.h>
#include <vtkDataArray.h>
#include <vtkFieldData.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkIdList.h>
#include <vtkInformation.h>
#include <vtkSmartPointer.h>
#include <vtkNew.h>
#include <vtkType.h>
#include <algorithm>
#include <cmath>
#include <iostream>
#include <string>

namespace {
void fields(vtkDataSet* ds, int seed) {
    vtkNew<vtkDoubleArray> temperature;
    temperature->SetName("Temperature");
    temperature->SetNumberOfComponents(1);
    vtkNew<vtkIntArray> nodeId;
    nodeId->SetName("NodeId");
    vtkNew<vtkDoubleArray> velocity;
    velocity->SetName("Velocity");
    velocity->SetNumberOfComponents(3);
    for (vtkIdType i = 0; i < ds->GetNumberOfPoints(); ++i) {
        temperature->InsertNextValue(120.0 + seed * 7.0 + i * 0.25);
        nodeId->InsertNextValue(seed * 1000 + static_cast<int>(i));
        velocity->InsertNextTuple3(seed + i * 0.1, i * 0.2, -seed * 0.5);
    }
    ds->GetPointData()->AddArray(temperature);
    ds->GetPointData()->AddArray(nodeId);
    ds->GetPointData()->AddArray(velocity);
    vtkNew<vtkDoubleArray> pressure;
    pressure->SetName("Pressure");
    vtkNew<vtkIntArray> material;
    material->SetName("MaterialId");
    vtkNew<vtkDoubleArray> flux;
    flux->SetName("Flux");
    flux->SetNumberOfComponents(3);
    for (vtkIdType i = 0; i < ds->GetNumberOfCells(); ++i) {
        pressure->InsertNextValue(90.0 + seed * 4.0 + i * 0.5);
        material->InsertNextValue(seed * 10 + static_cast<int>(i % 3));
        flux->InsertNextTuple3(i * 0.3, seed * 0.7, i * -0.1);
    }
    ds->GetCellData()->AddArray(pressure);
    ds->GetCellData()->AddArray(material);
    ds->GetCellData()->AddArray(flux);
}

vtkSmartPointer<vtkPoints> makePoints(bool warp) {
    vtkNew<vtkPoints> pts;
    pts->SetDataTypeToDouble();
    for (int k = 0; k < 2; ++k)
        for (int j = 0; j < 3; ++j)
            for (int i = 0; i < 3; ++i)
                pts->InsertNextPoint(i + (warp ? 0.13 * j * k : 0.0),
                                     j + (warp ? 0.07 * i * k : 0.0),
                                     k + (warp ? 0.05 * i * j : 0.0));
    return pts;
}

vtkSmartPointer<vtkPolyData> makePoly() {
    vtkNew<vtkPolyData> ds;
    ds->SetPoints(makePoints(false));
    vtkNew<vtkCellArray> polys;
    for (int j = 0; j < 2; ++j)
        for (int i = 0; i < 2; ++i) {
            const vtkIdType a = j * 3 + i;
            vtkIdType t1[3] = {a, a + 1, a + 3};
            vtkIdType t2[3] = {a + 1, a + 4, a + 3};
            polys->InsertNextCell(3, t1);
            polys->InsertNextCell(3, t2);
        }
    ds->SetPolys(polys);
    fields(ds, 1);
    return ds;
}

vtkSmartPointer<vtkUnstructuredGrid> makeUnstructured() {
    vtkNew<vtkUnstructuredGrid> ds;
    ds->SetPoints(makePoints(false));
    for (int j = 0; j < 2; ++j)
        for (int i = 0; i < 2; ++i) {
            const vtkIdType a = j * 3 + i;
            vtkIdType t1[3] = {a, a + 1, a + 3};
            vtkIdType t2[3] = {a + 1, a + 4, a + 3};
            ds->InsertNextCell(VTK_TRIANGLE, 3, t1);
            ds->InsertNextCell(VTK_TRIANGLE, 3, t2);
        }
    fields(ds, 2);
    return ds;
}

vtkSmartPointer<vtkRectilinearGrid> makeRectilinear() {
    vtkNew<vtkRectilinearGrid> ds;
    ds->SetDimensions(3, 3, 2);
    vtkNew<vtkDoubleArray> x; vtkNew<vtkDoubleArray> y; vtkNew<vtkDoubleArray> z;
    for (double v : {0.0, 0.8, 2.7}) x->InsertNextValue(v);
    for (double v : {0.0, 1.4, 3.1}) y->InsertNextValue(v);
    for (double v : {0.0, 1.9}) z->InsertNextValue(v);
    ds->SetXCoordinates(x); ds->SetYCoordinates(y); ds->SetZCoordinates(z);
    fields(ds, 3);
    return ds;
}

vtkSmartPointer<vtkStructuredGrid> makeStructured() {
    vtkNew<vtkStructuredGrid> ds;
    ds->SetDimensions(3, 3, 2);
    ds->SetPoints(makePoints(true));
    fields(ds, 4);
    return ds;
}

void setBlock(vtkMultiBlockDataSet* parent, unsigned index, vtkDataObject* child, const char* name) {
    parent->SetBlock(index, child);
    parent->GetMetaData(index)->Set(vtkCompositeDataSet::NAME(), name);
}

bool compareArraySet(vtkFieldData* a, vtkFieldData* b, const std::string& label,
                     double tol, double& maximum, long long& checked) {
    if (!a || !b || a->GetNumberOfArrays() != b->GetNumberOfArrays()) return false;
    for (int n = 0; n < a->GetNumberOfArrays(); ++n) {
        auto* x = vtkDataArray::SafeDownCast(a->GetAbstractArray(n));
        auto* y = vtkDataArray::SafeDownCast(b->GetAbstractArray(n));
        if (!x || !y || !x->GetName() || !y->GetName() ||
            std::string(x->GetName()) != y->GetName() ||
            x->GetDataType() != y->GetDataType() ||
            x->GetNumberOfComponents() != y->GetNumberOfComponents() ||
            x->GetNumberOfTuples() != y->GetNumberOfTuples()) return false;
        const bool integer = x->GetDataType() != VTK_DOUBLE && x->GetDataType() != VTK_FLOAT;
        for (vtkIdType i = 0; i < x->GetNumberOfTuples(); ++i)
            for (int j = 0; j < x->GetNumberOfComponents(); ++j) {
                const double lhs = x->GetComponent(i, j);
                const double rhs = y->GetComponent(i, j);
                if (!std::isfinite(lhs) || !std::isfinite(rhs)) return false;
                const double diff = std::abs(lhs - rhs);
                maximum = std::max(maximum, diff);
                if (diff > (integer ? 0.0 : tol)) return false;
                ++checked;
            }
        std::cout << "EM_ARRAY_OK " << label << " " << x->GetName()
                  << " type=" << x->GetDataType()
                  << " components=" << x->GetNumberOfComponents()
                  << " tuples=" << x->GetNumberOfTuples() << "\n";
    }
    return true;
}

bool compareDataSet(vtkDataSet* a, vtkDataSet* b, const std::string& path,
                    double tol, double& maximum, long long& checked) {
    if (!a || !b || a->GetDataObjectType() != b->GetDataObjectType() ||
        a->GetNumberOfPoints() != b->GetNumberOfPoints() ||
        a->GetNumberOfCells() != b->GetNumberOfCells()) return false;
    double p[3], q[3];
    for (vtkIdType i = 0; i < a->GetNumberOfPoints(); ++i) {
        a->GetPoint(i, p); b->GetPoint(i, q);
        for (int c = 0; c < 3; ++c) {
            const double d = std::abs(p[c] - q[c]);
            maximum = std::max(maximum, d);
            if (!std::isfinite(d) || d > tol) return false;
            ++checked;
        }
    }
    vtkNew<vtkIdList> idsA; vtkNew<vtkIdList> idsB;
    for (vtkIdType i = 0; i < a->GetNumberOfCells(); ++i) {
        if (a->GetCellType(i) != b->GetCellType(i)) return false;
        a->GetCellPoints(i, idsA); b->GetCellPoints(i, idsB);
        if (idsA->GetNumberOfIds() != idsB->GetNumberOfIds()) return false;
        for (vtkIdType j = 0; j < idsA->GetNumberOfIds(); ++j)
            if (idsA->GetId(j) != idsB->GetId(j)) return false;
    }
    if (!compareArraySet(a->GetFieldData(), b->GetFieldData(), path + "/FieldData", tol, maximum, checked)) return false;
    if (!compareArraySet(a->GetPointData(), b->GetPointData(), path + "/PointData", tol, maximum, checked) ||
        !compareArraySet(a->GetCellData(), b->GetCellData(), path + "/CellData", tol, maximum, checked)) return false;
    std::cout << "EM_DATASET_OK " << path << " type=" << a->GetClassName()
              << " points=" << a->GetNumberOfPoints() << " cells=" << a->GetNumberOfCells() << "\n";
    return true;
}

bool compareBlocks(vtkMultiBlockDataSet* a, vtkMultiBlockDataSet* b,
                   const std::string& path, double tol, double& maximum, long long& checked) {
    if (!a || !b || a->GetNumberOfBlocks() != b->GetNumberOfBlocks()) return false;
    if (!compareArraySet(a->GetFieldData(), b->GetFieldData(),
                         path + "/FieldData", tol, maximum, checked)) return false;
    std::cout << "EM_BLOCK_COUNT " << path << "=" << a->GetNumberOfBlocks() << "\n";
    for (unsigned i = 0; i < a->GetNumberOfBlocks(); ++i) {
        const bool hasA = a->HasMetaData(i) && a->GetMetaData(i)->Has(vtkCompositeDataSet::NAME());
        const bool hasB = b->HasMetaData(i) && b->GetMetaData(i)->Has(vtkCompositeDataSet::NAME());
        if (hasA != hasB) return false;
        std::string name;
        if (hasA) {
            name = a->GetMetaData(i)->Get(vtkCompositeDataSet::NAME());
            if (name != b->GetMetaData(i)->Get(vtkCompositeDataSet::NAME())) return false;
        }
        vtkDataObject* x = a->GetBlock(i);
        vtkDataObject* y = b->GetBlock(i);
        if ((x == nullptr) != (y == nullptr)) return false;
        const std::string next = path + "/" + std::to_string(i) + ":" + name;
        if (!x) continue;
        if (x->GetDataObjectType() != y->GetDataObjectType()) return false;
        if (auto* nested = vtkMultiBlockDataSet::SafeDownCast(x)) {
            if (!compareBlocks(nested, vtkMultiBlockDataSet::SafeDownCast(y), next, tol, maximum, checked)) return false;
        } else if (!compareDataSet(vtkDataSet::SafeDownCast(x), vtkDataSet::SafeDownCast(y), next, tol, maximum, checked)) {
            return false;
        }
        std::cout << "EM_BLOCK_OK " << next << "\n";
    }
    return true;
}
} // namespace

#if defined(_WIN32)
#define FORVTK_EM_API __declspec(dllexport)
#else
#define FORVTK_EM_API
#endif

extern "C" FORVTK_EM_API int forvtk_vtm_create_fixture(const char* filename) {
    if (!filename || !*filename) return 0;
    vtkNew<vtkMultiBlockDataSet> root;
    root->SetNumberOfBlocks(3);
    auto poly = makePoly();
    auto unstructured = makeUnstructured();
    auto rect = makeRectilinear();
    auto structured = makeStructured();
    setBlock(root, 0, poly, "Surface");
    setBlock(root, 1, unstructured, "VolumeMesh");
    vtkNew<vtkMultiBlockDataSet> nested;
    nested->SetNumberOfBlocks(2);
    setBlock(nested, 0, rect, "Rectilinear");
    setBlock(nested, 1, structured, "WarpedStructured");
    setBlock(root, 2, nested, "NestedGrids");
    vtkNew<vtkXMLMultiBlockDataWriter> writer;
    writer->SetFileName(filename);
    writer->SetInputData(root);
    const int ok = writer->Write();
    if (ok == 1) std::cout << "EM_FIXTURE_CREATED=" << filename << "\n";
    return ok;
}

extern "C" FORVTK_EM_API int forvtk_vtm_roundtrip_compare(void* original, void* restored, double tolerance) {
    if (!std::isfinite(tolerance) || tolerance < 0) return 0;
    double maximum = 0.0;
    long long checked = 0;
    const bool ok = compareBlocks(static_cast<vtkMultiBlockDataSet*>(original),
                                  static_cast<vtkMultiBlockDataSet*>(restored),
                                  "root", tolerance, maximum, checked);
    if (!ok) { std::cerr << "EM_ROUNDTRIP_COMPARE_FAIL\n"; return 0; }
    std::cout << "EM_VALUES_CHECKED=" << checked << "\n"
              << "EM_MAX_ABS_DIFF=" << maximum << "\n";
    return 1;
}

// Returns 1 only when a deliberately corrupted deep copy is rejected.
extern "C" FORVTK_EM_API int forvtk_vtm_roundtrip_negative_probe(
    void* original, void* restored, double tolerance) {
    if (!original || !restored || !std::isfinite(tolerance) || tolerance < 0) return 0;
    auto* source = static_cast<vtkMultiBlockDataSet*>(original);
    auto* result = static_cast<vtkMultiBlockDataSet*>(restored);
    vtkSmartPointer<vtkMultiBlockDataSet> altered = vtkSmartPointer<vtkMultiBlockDataSet>::New();
    altered->DeepCopy(result);
    if (!forvtk_negative_test::mutate(altered.GetPointer())) return 0;
    const int comparison = forvtk_vtm_roundtrip_compare(source, altered.GetPointer(), tolerance);
    if (comparison != 0) return 0;
    std::cout << "FIX8G32N_VTM_NEGATIVE_PASS\n";
    return 1;
}
