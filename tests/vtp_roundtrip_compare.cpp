#include "negative_probe.hpp"
// ForVtk-specific test helper (not a native VTK API).
// Compare vtkPolyData geometry, four cell families and numeric attribute arrays.
#include <vtkPolyData.h>
#include <vtkCellArray.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkFieldData.h>
#include <vtkAbstractArray.h>
#include <vtkDataArray.h>
#include <vtkCell.h>
#include <vtkIdList.h>
#include <vtkType.h>
#include <algorithm>
#include <cmath>
#include <iostream>
#include <string>

namespace {
bool equal_number(double a, double b, double tolerance, double& maximum) {
    if (!std::isfinite(a) || !std::isfinite(b)) return a == b;
    const double delta = std::abs(a - b);
    maximum = std::max(maximum, delta);
    return delta <= tolerance;
}

bool compare_arrays(vtkFieldData* a, vtkFieldData* b, const char* association,
                    double tolerance, double& maximum, long long& count) {
    if (!a || !b || a->GetNumberOfArrays() != b->GetNumberOfArrays()) {
        std::cerr << "EJ_FAIL " << association << " array count\n";
        return false;
    }
    for (int i = 0; i < a->GetNumberOfArrays(); ++i) {
        vtkAbstractArray* x = a->GetAbstractArray(i);
        vtkAbstractArray* y = b->GetAbstractArray(i);
        if (!x || !y || std::string(x->GetName() ? x->GetName() : "") !=
                         std::string(y->GetName() ? y->GetName() : "")) {
            std::cerr << "EJ_FAIL " << association << " array name/order " << i << "\n";
            return false;
        }
        if (x->GetDataType() != y->GetDataType() ||
            x->GetNumberOfComponents() != y->GetNumberOfComponents() ||
            x->GetNumberOfTuples() != y->GetNumberOfTuples()) {
            std::cerr << "EJ_FAIL " << association << " array metadata " << i << "\n";
            return false;
        }
        vtkDataArray* nx = vtkDataArray::SafeDownCast(x);
        vtkDataArray* ny = vtkDataArray::SafeDownCast(y);
        if (!nx || !ny) {
            std::cerr << "EJ_FAIL unsupported nonnumeric array\n";
            return false;
        }
        const bool integer = nx->GetDataType() != VTK_FLOAT && nx->GetDataType() != VTK_DOUBLE;
        for (vtkIdType tuple = 0; tuple < nx->GetNumberOfTuples(); ++tuple) {
            for (int component = 0; component < nx->GetNumberOfComponents(); ++component) {
                if (!equal_number(nx->GetComponent(tuple, component),
                                  ny->GetComponent(tuple, component),
                                  integer ? 0.0 : tolerance, maximum)) {
                    std::cerr << "EJ_FAIL " << association << " value " << i
                              << " tuple=" << tuple << " component=" << component << "\n";
                    return false;
                }
                ++count;
            }
        }
        std::cout << "EJ_ARRAY_OK " << association << " " << x->GetName()
                  << " type=" << x->GetDataType()
                  << " components=" << x->GetNumberOfComponents()
                  << " tuples=" << x->GetNumberOfTuples() << "\n";
    }
    return true;
}

bool compare_family(vtkCellArray* a, vtkCellArray* b, const char* family,
                    long long& count) {
    if (!a || !b || a->GetNumberOfCells() != b->GetNumberOfCells()) {
        std::cerr << "EJ_FAIL " << family << " cell count\n";
        return false;
    }
    vtkIdType count_a = 0, count_b = 0;
    const vtkIdType* ids_a = nullptr;
    const vtkIdType* ids_b = nullptr;
    a->InitTraversal();
    b->InitTraversal();
    while (a->GetNextCell(count_a, ids_a)) {
        if (!b->GetNextCell(count_b, ids_b) || count_a != count_b) {
            std::cerr << "EJ_FAIL " << family << " connectivity length\n";
            return false;
        }
        for (vtkIdType i = 0; i < count_a; ++i) {
            if (ids_a[i] != ids_b[i]) {
                std::cerr << "EJ_FAIL " << family << " connectivity\n";
                return false;
            }
            ++count;
        }
    }
    if (b->GetNextCell(count_b, ids_b)) return false;
    std::cout << "EJ_FAMILY_OK " << family << " cells=" << a->GetNumberOfCells() << "\n";
    return true;
}
} // namespace

#if defined(_WIN32)
#define FORVTK_EJ_API __declspec(dllexport)
#else
#define FORVTK_EJ_API
#endif

extern "C" FORVTK_EJ_API int forvtk_vtp_roundtrip_compare(void* original, void* restored,
                                                          double tolerance) {
    vtkPolyData* a = static_cast<vtkPolyData*>(original);
    vtkPolyData* b = static_cast<vtkPolyData*>(restored);
    if (!a || !b || tolerance < 0.0 || !std::isfinite(tolerance)) return 0;
    if (a->GetNumberOfPoints() == 0 || a->GetNumberOfCells() == 0 ||
        a->GetNumberOfPoints() != b->GetNumberOfPoints() ||
        a->GetNumberOfCells() != b->GetNumberOfCells()) {
        std::cerr << "EJ_FAIL point/cell counts\n";
        return 0;
    }

    double maximum = 0.0;
    long long checked = 0;
    for (vtkIdType i = 0; i < a->GetNumberOfPoints(); ++i) {
        double x[3], y[3];
        a->GetPoint(i, x);
        b->GetPoint(i, y);
        for (int j = 0; j < 3; ++j) {
            if (!equal_number(x[j], y[j], tolerance, maximum)) {
                std::cerr << "EJ_FAIL point coordinates " << i << "\n";
                return 0;
            }
            ++checked;
        }
    }
    if (!compare_family(a->GetVerts(), b->GetVerts(), "Verts", checked) ||
        !compare_family(a->GetLines(), b->GetLines(), "Lines", checked) ||
        !compare_family(a->GetPolys(), b->GetPolys(), "Polys", checked) ||
        !compare_family(a->GetStrips(), b->GetStrips(), "Strips", checked)) return 0;

    for (vtkIdType i = 0; i < a->GetNumberOfCells(); ++i) {
        if (a->GetCellType(i) != b->GetCellType(i)) {
            std::cerr << "EJ_FAIL cell type " << i << "\n";
            return 0;
        }
    }
    if (!compare_arrays(a->GetFieldData(), b->GetFieldData(), "FieldData",
                        tolerance, maximum, checked)) return 0;
    if (!compare_arrays(a->GetPointData(), b->GetPointData(), "PointData",
                        tolerance, maximum, checked) ||
        !compare_arrays(a->GetCellData(), b->GetCellData(), "CellData",
                        tolerance, maximum, checked)) return 0;

    std::cout << "EJ_POINTS=" << a->GetNumberOfPoints() << "\n"
              << "EJ_CELLS=" << a->GetNumberOfCells() << "\n"
              << "EJ_VALUES_CHECKED=" << checked << "\n"
              << "EJ_MAX_ABS_DIFF=" << maximum << "\n";
    return 1;
}

// Returns 1 only when a deliberately corrupted deep copy is rejected.
extern "C" FORVTK_EJ_API int forvtk_vtp_roundtrip_negative_probe(
    void* original, void* restored, double tolerance) {
    if (!original || !restored || !std::isfinite(tolerance) || tolerance < 0) return 0;
    auto* source = static_cast<vtkPolyData*>(original);
    auto* result = static_cast<vtkPolyData*>(restored);
    vtkSmartPointer<vtkPolyData> altered = vtkSmartPointer<vtkPolyData>::New();
    altered->DeepCopy(result);
    if (!forvtk_negative_test::mutate(altered.GetPointer())) return 0;
    const int comparison = forvtk_vtp_roundtrip_compare(source, altered.GetPointer(), tolerance);
    if (comparison != 0) return 0;
    std::cout << "FIX8G32N_VTP_NEGATIVE_PASS\n";
    return 1;
}
