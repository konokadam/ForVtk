#include <vtkCamera.h>
extern "C" __declspec(dllexport) void* vtkCamera_New() { return vtkCamera::New(); }

extern "C" __declspec(dllexport) void vtkCamera_Azimuth(void* p,double v) {
    if(p) static_cast<vtkCamera*>(p)->Azimuth(v);
}

extern "C" __declspec(dllexport) void vtkCamera_Elevation(void* p,double v) {
    if(p) static_cast<vtkCamera*>(p)->Elevation(v);
}

extern "C" __declspec(dllexport) void vtkCamera_Zoom(void* p,double v) {
    if(p) static_cast<vtkCamera*>(p)->Zoom(v);
}
