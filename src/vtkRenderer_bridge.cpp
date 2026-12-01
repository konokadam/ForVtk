// Native vtkRenderer ABI and compatibility helpers.
#include <vtkRenderer.h>
#include <vtkActor.h>
#include <vtkActorCollection.h>
#include <vtkScalarBarActor.h>
#define API __declspec(dllexport)

extern "C" {
__declspec(dllexport) void* fv_renderer_new() { return vtkRenderer::New(); }
}

extern "C" {
__declspec(dllexport) void fv_renderer_add_actor(void* r, void* a) { if(r && a) static_cast<vtkRenderer*>(r)->AddActor(static_cast<vtkActor*>(a)); }
}

extern "C" {
__declspec(dllexport) int fv_renderer_actor_count(void* r) { return r ? static_cast<vtkRenderer*>(r)->GetActors()->GetNumberOfItems() : -1; }
}

extern "C" __declspec(dllexport) void fv_renderer_reset_camera(void* r) {
    if (r) static_cast<vtkRenderer*>(r)->ResetCamera();
}

extern "C" {
__declspec(dllexport) void fv_rc3b7_renderer_background(void* r,double x,double y,double z) { if(r) static_cast<vtkRenderer*>(r)->SetBackground(x,y,z); }
}

extern "C" {
API void fv_c2_renderer_bar(void* r,void* b){if(r&&b) static_cast<vtkRenderer*>(r)->AddViewProp(static_cast<vtkScalarBarActor*>(b));}
}

