#include "negative_probe.hpp"
// ForVtk-specific test helper, NOT a native VTK public API.
#include <vtkRectilinearGrid.h>
#include <vtkDataArray.h>
#include <vtkFieldData.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkAbstractArray.h>
#include <vtkType.h>
#include <algorithm>
#include <cmath>
#include <iostream>
#include <string>

namespace {
bool equal_value(double x, double y, double tolerance, double& maximum) {
    if (!std::isfinite(x) || !std::isfinite(y)) return x == y;
    const double delta = std::abs(x - y);
    maximum = std::max(maximum, delta);
    return delta <= tolerance;
}
bool compare_numeric(vtkDataArray* a, vtkDataArray* b, const char* name,
                     double tolerance, double& maximum, long long& checked) {
    if (!a || !b || a->GetDataType() != b->GetDataType() ||
        a->GetNumberOfComponents() != b->GetNumberOfComponents() ||
        a->GetNumberOfTuples() != b->GetNumberOfTuples()) {
        std::cerr << "EK_FAIL metadata " << name << "\n";
        return false;
    }
    const bool integer = a->GetDataType() != VTK_FLOAT && a->GetDataType() != VTK_DOUBLE;
    for (vtkIdType i = 0; i < a->GetNumberOfTuples(); ++i) {
        for (int j = 0; j < a->GetNumberOfComponents(); ++j) {
            if (!equal_value(a->GetComponent(i, j), b->GetComponent(i, j),
                             integer ? 0.0 : tolerance, maximum)) {
                std::cerr << "EK_FAIL value " << name << " tuple=" << i
                          << " component=" << j << "\n";
                return false;
            }
            ++checked;
        }
    }
    return true;
}
bool compare_arrays(vtkFieldData* a, vtkFieldData* b, const char* association,
                    double tolerance, double& maximum, long long& checked) {
    if (!a || !b || a->GetNumberOfArrays() != b->GetNumberOfArrays()) {
        std::cerr << "EK_FAIL array count " << association << "\n";
        return false;
    }
    for (int i = 0; i < a->GetNumberOfArrays(); ++i) {
        vtkAbstractArray* x = a->GetAbstractArray(i);
        vtkAbstractArray* y = b->GetAbstractArray(i);
        const std::string nx = x && x->GetName() ? x->GetName() : "";
        const std::string ny = y && y->GetName() ? y->GetName() : "";
        if (!x || !y || nx != ny) {
            std::cerr << "EK_FAIL array name/order " << association << "\n";
            return false;
        }
        if (!compare_numeric(vtkDataArray::SafeDownCast(x),
                             vtkDataArray::SafeDownCast(y), nx.c_str(),
                             tolerance, maximum, checked)) return false;
        std::cout << "EK_ARRAY_OK " << association << " " << nx
                  << " type=" << x->GetDataType()
                  << " components=" << x->GetNumberOfComponents()
                  << " tuples=" << x->GetNumberOfTuples() << "\n";
    }
    return true;
}
} // namespace

#if defined(_WIN32)
#define FORVTK_EK_API __declspec(dllexport)
#else
#define FORVTK_EK_API
#endif

extern "C" FORVTK_EK_API int forvtk_vtr_roundtrip_compare(void* original,
                                                            void* restored,
                                                            double tolerance) {
    auto* a = static_cast<vtkRectilinearGrid*>(original);
    auto* b = static_cast<vtkRectilinearGrid*>(restored);
    if (!a || !b || tolerance < 0 || !std::isfinite(tolerance)) return 0;
    int da[3], db[3];
    int extent_a[6], extent_b[6];
    a->GetExtent(extent_a);
    b->GetExtent(extent_b);
    for (int i = 0; i < 6; ++i) {
        if (extent_a[i] != extent_b[i]) return 0;
    }
    a->GetDimensions(da);
    b->GetDimensions(db);
    for (int i = 0; i < 3; ++i) {
        if (da[i] != db[i] || da[i] < 2) {
            std::cerr << "EK_FAIL dimensions\n";
            return 0;
        }
    }
    if (a->GetNumberOfPoints() != b->GetNumberOfPoints() ||
        a->GetNumberOfCells() != b->GetNumberOfCells()) {
        std::cerr << "EK_FAIL point/cell counts\n";
        return 0;
    }
    double maximum = 0.0;
    long long checked = 0;
    vtkDataArray* axes_a[3] = {a->GetXCoordinates(), a->GetYCoordinates(), a->GetZCoordinates()};
    vtkDataArray* axes_b[3] = {b->GetXCoordinates(), b->GetYCoordinates(), b->GetZCoordinates()};
    const char* names[3] = {"X", "Y", "Z"};
    for (int i = 0; i < 3; ++i) {
        if (!compare_numeric(axes_a[i], axes_b[i], names[i], tolerance, maximum, checked) ||
            axes_a[i]->GetNumberOfTuples() != da[i]) return 0;
        std::cout << "EK_AXIS_OK " << names[i] << " tuples=" << da[i] << "\n";
    }
    if (!compare_arrays(a->GetFieldData(), b->GetFieldData(), "FieldData",
                        tolerance, maximum, checked)) return 0;
    if (!compare_arrays(a->GetPointData(), b->GetPointData(), "PointData",
                        tolerance, maximum, checked) ||
        !compare_arrays(a->GetCellData(), b->GetCellData(), "CellData",
                        tolerance, maximum, checked)) return 0;
    std::cout << "EK_DIMS=" << da[0] << "," << da[1] << "," << da[2] << "\n"
              << "EK_POINTS=" << a->GetNumberOfPoints() << "\n"
              << "EK_CELLS=" << a->GetNumberOfCells() << "\n"
              << "EK_VALUES_CHECKED=" << checked << "\n"
              << "EK_MAX_ABS_DIFF=" << maximum << "\n";
    return 1;
}

// Returns 1 only when a deliberately corrupted deep copy is rejected.
extern "C" FORVTK_EK_API int forvtk_vtr_roundtrip_negative_probe(
    void* original, void* restored, double tolerance) {
    if (!original || !restored || !std::isfinite(tolerance) || tolerance < 0) return 0;
    auto* source = static_cast<vtkRectilinearGrid*>(original);
    auto* result = static_cast<vtkRectilinearGrid*>(restored);
    vtkSmartPointer<vtkRectilinearGrid> altered = vtkSmartPointer<vtkRectilinearGrid>::New();
    altered->DeepCopy(result);
    if (!forvtk_negative_test::mutate(altered.GetPointer())) return 0;
    const int comparison = forvtk_vtr_roundtrip_compare(source, altered.GetPointer(), tolerance);
    if (comparison != 0) return 0;
    std::cout << "FIX8G32N_VTR_NEGATIVE_PASS\n";
    return 1;
}
