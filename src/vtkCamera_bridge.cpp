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

extern "C" __declspec(dllexport) void vtkCamera_SetClippingRange(void* p,const double* v) {
    if (p && v) static_cast<vtkCamera*>(p)->SetClippingRange(v[0],v[1]);
}
extern "C" __declspec(dllexport) void vtkCamera_GetClippingRange(void* p,double* v) {
    if (!p || !v) return;
    const double* r = static_cast<vtkCamera*>(p)->GetClippingRange();
    v[0] = r[0]; v[1] = r[1];
}

extern "C" __declspec(dllexport) void vtkCamera_ParallelProjectionOn(void* p) {
    if (p) static_cast<vtkCamera*>(p)->ParallelProjectionOn();
}
extern "C" __declspec(dllexport) void vtkCamera_SetParallelScale(void* p,double v) {
    if (p) static_cast<vtkCamera*>(p)->SetParallelScale(v);
}
extern "C" __declspec(dllexport) double vtkCamera_GetParallelScale(void* p) {
    return p ? static_cast<vtkCamera*>(p)->GetParallelScale() : 0.0;
}

extern "C" __declspec(dllexport) void vtkCamera_SetPosition(void* p, const double* v) {
    if (p && v) static_cast<vtkCamera*>(p)->SetPosition(v);
}

extern "C" __declspec(dllexport) void vtkCamera_GetPosition(void* p, double* v) {
    if (!p || !v) return;
    const double* r = static_cast<vtkCamera*>(p)->GetPosition();
    for (int i = 0; i < 3; ++i) v[i] = r[i];
}

extern "C" __declspec(dllexport) void vtkCamera_SetFocalPoint(void* p, const double* v) {
    if (p && v) static_cast<vtkCamera*>(p)->SetFocalPoint(v);
}

extern "C" __declspec(dllexport) void vtkCamera_GetFocalPoint(void* p, double* v) {
    if (!p || !v) return;
    const double* r = static_cast<vtkCamera*>(p)->GetFocalPoint();
    for (int i = 0; i < 3; ++i) v[i] = r[i];
}

extern "C" __declspec(dllexport) void vtkCamera_SetViewUp(void* p, const double* v) {
    if (p && v) static_cast<vtkCamera*>(p)->SetViewUp(v);
}

extern "C" __declspec(dllexport) void vtkCamera_GetViewUp(void* p, double* v) {
    if (!p || !v) return;
    const double* r = static_cast<vtkCamera*>(p)->GetViewUp();
    for (int i = 0; i < 3; ++i) v[i] = r[i];
}

extern "C" __declspec(dllexport) void vtkCamera_GetDirectionOfProjection(void* p, double* v) {
    if (!p || !v) return;
    const double* r = static_cast<vtkCamera*>(p)->GetDirectionOfProjection();
    for (int i = 0; i < 3; ++i) v[i] = r[i];
}

extern "C" __declspec(dllexport) void vtkCamera_SetDistance(void* p, double v) {
    if (p) static_cast<vtkCamera*>(p)->SetDistance(v);
}

extern "C" __declspec(dllexport) double vtkCamera_GetDistance(void* p) {
    return p ? static_cast<vtkCamera*>(p)->GetDistance() : 0;
}

extern "C" __declspec(dllexport) void vtkCamera_OrthogonalizeViewUp(void* p) {
    if (p) static_cast<vtkCamera*>(p)->OrthogonalizeViewUp();
}

extern "C" __declspec(dllexport) void vtkCamera_SetParallelProjection(void* p, int v) {
    if (p) static_cast<vtkCamera*>(p)->SetParallelProjection(v != 0);
}

extern "C" __declspec(dllexport) int vtkCamera_GetParallelProjection(void* p) {
    return p ? static_cast<vtkCamera*>(p)->GetParallelProjection() : 0;
}

extern "C" __declspec(dllexport) void vtkCamera_ParallelProjectionOff(void* p) {
    if (p) static_cast<vtkCamera*>(p)->ParallelProjectionOff();
}
