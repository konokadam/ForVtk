#include "negative_probe.hpp"
// ForVtk-specific validation helper; NOT part of native VTK public API.
// Compares original and re-read vtkUnstructuredGrid objects without altering either.
#include <vtkUnstructuredGrid.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataArray.h>
#include <vtkFieldData.h>
#include <vtkAbstractArray.h>
#include <vtkPoints.h>
#include <vtkCell.h>
#include <vtkIdList.h>
#include <cmath>
#include <algorithm>
#include <iostream>
#include <string>

namespace {
bool close_value(double a, double b, double tol, double& maxdiff) {
    if (!std::isfinite(a) || !std::isfinite(b)) return a == b;
    const double d = std::abs(a-b);
    maxdiff = std::max(maxdiff,d);
    return d <= tol;
}
bool arrays_equal(vtkFieldData* x, vtkFieldData* y, const char* association,
                  double tol, double& maxdiff, long long& checked) {
    if (x->GetNumberOfArrays() != y->GetNumberOfArrays()) {
        std::cerr << "EI_FAIL " << association << " array count\n"; return false;
    }
    for (int i=0; i<x->GetNumberOfArrays(); ++i) {
        auto* a=x->GetAbstractArray(i); auto* b=y->GetAbstractArray(i);
        if (!a || !b || std::string(a->GetName()?a->GetName():"") !=
            std::string(b->GetName()?b->GetName():"")) {
            std::cerr << "EI_FAIL " << association << " array name/order " << i << "\n"; return false;
        }
        if (a->GetDataType()!=b->GetDataType() ||
            a->GetNumberOfComponents()!=b->GetNumberOfComponents() ||
            a->GetNumberOfTuples()!=b->GetNumberOfTuples()) {
            std::cerr << "EI_FAIL " << association << " metadata " << a->GetName() << "\n"; return false;
        }
        auto* na=vtkDataArray::SafeDownCast(a); auto* nb=vtkDataArray::SafeDownCast(b);
        if (!na || !nb) {
            std::cerr << "EI_FAIL nonnumeric array not supported: " << a->GetName() << "\n"; return false;
        }
        const bool integer = na->GetDataType()!=VTK_FLOAT && na->GetDataType()!=VTK_DOUBLE;
        for (vtkIdType t=0;t<na->GetNumberOfTuples();++t) {
            for (int c=0;c<na->GetNumberOfComponents();++c) {
                if (!close_value(na->GetComponent(t,c),nb->GetComponent(t,c),integer?0.0:tol,maxdiff)) {
                    std::cerr << "EI_FAIL " << association << " array=" << a->GetName()
                              << " tuple=" << t << " component=" << c << "\n"; return false;
                }
                ++checked;
            }
        }
        std::cout << "EI_ARRAY_OK " << association << " " << a->GetName()
                  << " type=" << a->GetDataType() << " components=" << a->GetNumberOfComponents()
                  << " tuples=" << a->GetNumberOfTuples() << "\n";
    }
    return true;
}
}
#if defined(_WIN32)
#define FORVTK_EI_API __declspec(dllexport)
#else
#define FORVTK_EI_API
#endif
extern "C" FORVTK_EI_API int forvtk_vtu_roundtrip_compare(void* original, void* restored, double tolerance) {
    auto* a=static_cast<vtkUnstructuredGrid*>(original);
    auto* b=static_cast<vtkUnstructuredGrid*>(restored);
    if (!a || !b || tolerance<0 || !std::isfinite(tolerance)) return 0;
    if (a->GetNumberOfPoints()!=b->GetNumberOfPoints() ||
        a->GetNumberOfCells()!=b->GetNumberOfCells() || a->GetNumberOfPoints()==0 ||
        a->GetNumberOfCells()==0) {
        std::cerr << "EI_FAIL point/cell counts\n"; return 0;
    }
    double maxdiff=0.0; long long checked=0;
    for (vtkIdType i=0;i<a->GetNumberOfPoints();++i) {
        double x[3],y[3]; a->GetPoint(i,x);b->GetPoint(i,y);
        for (int j=0;j<3;++j) {
            if (!close_value(x[j],y[j],tolerance,maxdiff)) {
                std::cerr << "EI_FAIL point coordinates " << i << "\n"; return 0;
            }
            ++checked;
        }
    }
    for (vtkIdType i=0;i<a->GetNumberOfCells();++i) {
        if (a->GetCellType(i)!=b->GetCellType(i)) {
            std::cerr << "EI_FAIL cell type " << i << "\n"; return 0;
        }
        auto* ca=a->GetCell(i)->GetPointIds();auto* cb=b->GetCell(i)->GetPointIds();
        if (ca->GetNumberOfIds()!=cb->GetNumberOfIds()) {
            std::cerr << "EI_FAIL cell size " << i << "\n"; return 0;
        }
        for (vtkIdType j=0;j<ca->GetNumberOfIds();++j) {
            if (ca->GetId(j)!=cb->GetId(j)) {
                std::cerr << "EI_FAIL cell connectivity " << i << "\n"; return 0;
            }
            ++checked;
        }
    }
    if (!arrays_equal(a->GetFieldData(),b->GetFieldData(),"FieldData",tolerance,maxdiff,checked)) return 0;
    if (!arrays_equal(a->GetPointData(),b->GetPointData(),"PointData",tolerance,maxdiff,checked)) return 0;
    if (!arrays_equal(a->GetCellData(),b->GetCellData(),"CellData",tolerance,maxdiff,checked)) return 0;
    std::cout << "EI_POINTS=" << a->GetNumberOfPoints() << "\n"
              << "EI_CELLS=" << a->GetNumberOfCells() << "\n"
              << "EI_VALUES_CHECKED=" << checked << "\n"
              << "EI_MAX_ABS_DIFF=" << maxdiff << "\n";
    return 1;
}

// Returns 1 only when a deliberately corrupted deep copy is rejected.
extern "C" FORVTK_EI_API int forvtk_vtu_roundtrip_negative_probe(
    void* original, void* restored, double tolerance) {
    if (!original || !restored || !std::isfinite(tolerance) || tolerance < 0) return 0;
    auto* source = static_cast<vtkUnstructuredGrid*>(original);
    auto* result = static_cast<vtkUnstructuredGrid*>(restored);
    vtkSmartPointer<vtkUnstructuredGrid> altered = vtkSmartPointer<vtkUnstructuredGrid>::New();
    altered->DeepCopy(result);
    if (!forvtk_negative_test::mutate(altered.GetPointer())) return 0;
    const int comparison = forvtk_vtu_roundtrip_compare(source, altered.GetPointer(), tolerance);
    if (comparison != 0) return 0;
    std::cout << "FIX8G32N_VTU_NEGATIVE_PASS\n";
    return 1;
}
