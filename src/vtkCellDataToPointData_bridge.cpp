// Stage14K20EG: native VTK OOP bridge for cell-to-point interpolation.
// Returned output owns an extra reference, released by the Fortran wrapper.
#include <vtkCellDataToPointData.h>
#include <vtkUnstructuredGrid.h>

#if defined(_WIN32)
#define FORVTK_EG_API __declspec(dllexport)
#else
#define FORVTK_EG_API
#endif

extern "C" {
FORVTK_EG_API void* vtkCellDataToPointData_New() {
    return vtkCellDataToPointData::New();
}
FORVTK_EG_API void vtkCellDataToPointData_SetInputData(void* p, void* grid) {
    if (p && grid) static_cast<vtkCellDataToPointData*>(p)->SetInputData(static_cast<vtkUnstructuredGrid*>(grid));
}
FORVTK_EG_API void vtkCellDataToPointData_PassCellDataOn(void* p) {
    if (p) static_cast<vtkCellDataToPointData*>(p)->PassCellDataOn();
}
FORVTK_EG_API void vtkCellDataToPointData_Update(void* p) {
    if (p) static_cast<vtkCellDataToPointData*>(p)->Update();
}
FORVTK_EG_API void* vtkCellDataToPointData_GetOutput(void* p) {
    if (!p) return nullptr;
    auto* output = vtkUnstructuredGrid::SafeDownCast(static_cast<vtkCellDataToPointData*>(p)->GetOutput());
    if (!output) return nullptr;
    output->Register(nullptr);
    return output;
}
}


// Native filter and existing PolyData convenience bridge.
// RC3-D17B: native vtkCellDataToPointData bridge; reference ownership explicit.
#include <vtkCellDataToPointData.h>
#include <vtkUnstructuredGrid.h>
extern "C" {
__declspec(dllexport) void* fv_rc3d17b_c2p_new() {return vtkCellDataToPointData::New();}
__declspec(dllexport) void fv_rc3d17b_c2p_input(void* p,void* g) {
 if(p&&g) static_cast<vtkCellDataToPointData*>(p)->SetInputData(static_cast<vtkUnstructuredGrid*>(g));
}
__declspec(dllexport) void fv_rc3d17b_c2p_pass(void* p,int enabled) {
 if(p) static_cast<vtkCellDataToPointData*>(p)->SetPassCellData(enabled!=0);
}
__declspec(dllexport) void fv_rc3d17b_c2p_update(void* p) {
 if(p) static_cast<vtkCellDataToPointData*>(p)->Update();
}
__declspec(dllexport) void* fv_rc3d17b_c2p_output(void* p) {
 if(!p) return nullptr;
 auto* g=vtkUnstructuredGrid::SafeDownCast(static_cast<vtkCellDataToPointData*>(p)->GetOutput());
 if(g) g->Register(nullptr); // caller releases with vtkUnstructuredGrid%Delete()
 return g;
}
}

// RC3-D19C: PolyData contour and CellData-to-PointData support.
#include <vtkContourFilter.h>
#include <vtkCellDataToPointData.h>
#include <vtkPolyData.h>
extern "C" {

__declspec(dllexport) void* fv_rc3d19c_c2p_poly(void* d) {
 if(!d)return nullptr;
 auto* f=vtkCellDataToPointData::New();
 f->SetInputData(static_cast<vtkPolyData*>(d));
 f->Update();
 auto* out=vtkPolyData::SafeDownCast(f->GetOutput());
 if(out)out->Register(nullptr);
 f->Delete();
 return out; // caller owns one reference
}
}
