#include <vtkRectilinearGrid.h>
#include <vtkDoubleArray.h>
#include <vtkDataArray.h>
#include <vtkObjectBase.h>

// Rectilinear coordinate bridge; shared structured dispatch remains separate.
extern "C" {
#define API __declspec(dllexport)
API void fv_struct_setcoords(void* p,int axis,void* a){if(!p||!a)return;auto g=static_cast<vtkRectilinearGrid*>(p);auto* coords=vtkDoubleArray::SafeDownCast(static_cast<vtkObjectBase*>(a));if(!coords)return;switch(axis){case 0:g->SetXCoordinates(coords);break;case 1:g->SetYCoordinates(coords);break;case 2:g->SetZCoordinates(coords);break;}}
API void* fv_struct_getcoords(void* p,int axis){if(!p)return nullptr;auto* g=vtkRectilinearGrid::SafeDownCast(static_cast<vtkObjectBase*>(p));if(!g)return nullptr;vtkDataArray* a=nullptr;switch(axis){case 0:a=g->GetXCoordinates();break;case 1:a=g->GetYCoordinates();break;case 2:a=g->GetZCoordinates();break;default:return nullptr;}if(!a)return nullptr;if(auto* exact=vtkDoubleArray::SafeDownCast(a)){exact->Register(nullptr);return exact;}/* Legacy conversion for non-double coordinates. */auto cp=vtkDoubleArray::New();cp->DeepCopy(a);return cp;}
API void fv_struct_setcoords_generic(void* p, int axis, void* a) {
    auto* g = vtkRectilinearGrid::SafeDownCast(static_cast<vtkObjectBase*>(p));
    auto* coords = vtkDataArray::SafeDownCast(static_cast<vtkObjectBase*>(a));
    if (!g || !coords) return;
    switch (axis) {
    case 0: g->SetXCoordinates(coords); break;
    case 1: g->SetYCoordinates(coords); break;
    case 2: g->SetZCoordinates(coords); break;
    }
}
API void* fv_struct_getcoords_generic(void* p, int axis, int exact_double) {
    auto* g = vtkRectilinearGrid::SafeDownCast(static_cast<vtkObjectBase*>(p));
    if (!g) return nullptr;
    vtkDataArray* a = nullptr;
    switch (axis) {
    case 0: a = g->GetXCoordinates(); break;
    case 1: a = g->GetYCoordinates(); break;
    case 2: a = g->GetZCoordinates(); break;
    }
    if (!a || (exact_double && !vtkDoubleArray::SafeDownCast(a))) return nullptr;
    a->Register(nullptr);
    return a;
}
#undef API
}
