#include <vtkAxesActor.h>
#include <algorithm>
extern "C" __declspec(dllexport) void* vtkAxesActor_New() { return vtkAxesActor::New(); }
extern "C" __declspec(dllexport) void vtkAxesActor_SetTotalLength(void* p, const double* v) {
    if (p && v) static_cast<vtkAxesActor*>(p)->SetTotalLength(v[0],v[1],v[2]);
}
extern "C" __declspec(dllexport) void vtkAxesActor_GetTotalLength(void* p, double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxesActor*>(p)->GetTotalLength(),3,v);
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetNormalizedShaftLength(void* p, const double* v) {
    if (p && v) static_cast<vtkAxesActor*>(p)->SetNormalizedShaftLength(v[0],v[1],v[2]);
}
extern "C" __declspec(dllexport) void vtkAxesActor_GetNormalizedShaftLength(void* p, double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxesActor*>(p)->GetNormalizedShaftLength(),3,v);
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetNormalizedTipLength(void* p, const double* v) {
    if (p && v) static_cast<vtkAxesActor*>(p)->SetNormalizedTipLength(v[0],v[1],v[2]);
}
extern "C" __declspec(dllexport) void vtkAxesActor_GetNormalizedTipLength(void* p, double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxesActor*>(p)->GetNormalizedTipLength(),3,v);
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetNormalizedLabelPosition(void* p, const double* v) {
    if (p && v) static_cast<vtkAxesActor*>(p)->SetNormalizedLabelPosition(v[0],v[1],v[2]);
}
extern "C" __declspec(dllexport) void vtkAxesActor_GetNormalizedLabelPosition(void* p, double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxesActor*>(p)->GetNormalizedLabelPosition(),3,v);
}

#include <vtkProperty.h>
#include <cstring>
extern "C" __declspec(dllexport) void vtkAxesActor_SetConeResolution(void* p,int v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetConeResolution(v);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetConeResolution(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetConeResolution() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetSphereResolution(void* p,int v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetSphereResolution(v);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetSphereResolution(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetSphereResolution() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetCylinderResolution(void* p,int v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetCylinderResolution(v);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetCylinderResolution(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetCylinderResolution() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetConeRadius(void* p,double v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetConeRadius(v);
}
extern "C" __declspec(dllexport) double vtkAxesActor_GetConeRadius(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetConeRadius() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetSphereRadius(void* p,double v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetSphereRadius(v);
}
extern "C" __declspec(dllexport) double vtkAxesActor_GetSphereRadius(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetSphereRadius() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetCylinderRadius(void* p,double v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetCylinderRadius(v);
}
extern "C" __declspec(dllexport) double vtkAxesActor_GetCylinderRadius(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetCylinderRadius() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetShaftType(void* p,int v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetShaftType(v);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetShaftType(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetShaftType() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetTipType(void* p,int v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetTipType(v);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetTipType(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetTipType() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetAxisLabels(void* p,int v) {
    if (p) static_cast<vtkAxesActor*>(p)->SetAxisLabels(v != 0);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetAxisLabels(void* p) {
    return p ? static_cast<vtkAxesActor*>(p)->GetAxisLabels() : 0;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetXAxisLabelText(void* p,const char* v) {
    if (p && v) static_cast<vtkAxesActor*>(p)->SetXAxisLabelText(v);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetXAxisLabelText(void* p,char* v,int cap) {
    const char* s = p ? static_cast<vtkAxesActor*>(p)->GetXAxisLabelText() : nullptr;
    if (!s) return 0;
    int n = static_cast<int>(std::strlen(s));
    if (v && cap > 0) { int k = std::min(n,cap-1); std::memcpy(v,s,k); v[k]=0; }
    return n;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetYAxisLabelText(void* p,const char* v) {
    if (p && v) static_cast<vtkAxesActor*>(p)->SetYAxisLabelText(v);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetYAxisLabelText(void* p,char* v,int cap) {
    const char* s = p ? static_cast<vtkAxesActor*>(p)->GetYAxisLabelText() : nullptr;
    if (!s) return 0;
    int n = static_cast<int>(std::strlen(s));
    if (v && cap > 0) { int k = std::min(n,cap-1); std::memcpy(v,s,k); v[k]=0; }
    return n;
}
extern "C" __declspec(dllexport) void vtkAxesActor_SetZAxisLabelText(void* p,const char* v) {
    if (p && v) static_cast<vtkAxesActor*>(p)->SetZAxisLabelText(v);
}
extern "C" __declspec(dllexport) int vtkAxesActor_GetZAxisLabelText(void* p,char* v,int cap) {
    const char* s = p ? static_cast<vtkAxesActor*>(p)->GetZAxisLabelText() : nullptr;
    if (!s) return 0;
    int n = static_cast<int>(std::strlen(s));
    if (v && cap > 0) { int k = std::min(n,cap-1); std::memcpy(v,s,k); v[k]=0; }
    return n;
}
extern "C" __declspec(dllexport) void* vtkAxesActor_GetXAxisTipProperty(void* p) {
    auto* q = p ? static_cast<vtkAxesActor*>(p)->GetXAxisTipProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void* vtkAxesActor_GetXAxisShaftProperty(void* p) {
    auto* q = p ? static_cast<vtkAxesActor*>(p)->GetXAxisShaftProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void* vtkAxesActor_GetYAxisTipProperty(void* p) {
    auto* q = p ? static_cast<vtkAxesActor*>(p)->GetYAxisTipProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void* vtkAxesActor_GetYAxisShaftProperty(void* p) {
    auto* q = p ? static_cast<vtkAxesActor*>(p)->GetYAxisShaftProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void* vtkAxesActor_GetZAxisTipProperty(void* p) {
    auto* q = p ? static_cast<vtkAxesActor*>(p)->GetZAxisTipProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void* vtkAxesActor_GetZAxisShaftProperty(void* p) {
    auto* q = p ? static_cast<vtkAxesActor*>(p)->GetZAxisShaftProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
