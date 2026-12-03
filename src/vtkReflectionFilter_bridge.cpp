#include <vtkReflectionFilter.h>
#include <vtkUnstructuredGrid.h>
#define API __declspec(dllexport)
extern "C" {
API void* vtkReflectionFilter_New() { return vtkReflectionFilter::New(); }
API void vtkReflectionFilter_SetInputData(void* p, void* d) {
    if (p && d) static_cast<vtkReflectionFilter*>(p)->SetInputData(static_cast<vtkUnstructuredGrid*>(d));
}
API void vtkReflectionFilter_Update(void* p) { if (p) static_cast<vtkReflectionFilter*>(p)->Update(); }
API void* vtkReflectionFilter_GetOutput(void* p) {
    if (!p) return nullptr;
    auto* out = vtkUnstructuredGrid::SafeDownCast(static_cast<vtkReflectionFilter*>(p)->GetOutput());
    if (out) out->Register(nullptr);
    return out;
}
API void vtkReflectionFilter_SetPlane(void* p, int v) {
    if (p) static_cast<vtkReflectionFilter*>(p)->SetPlane(v);
}
API int vtkReflectionFilter_GetPlane(void* p) {
    return p ? static_cast<vtkReflectionFilter*>(p)->GetPlane() : 0;
}
API void vtkReflectionFilter_SetCenter(void* p, double v) {
    if (p) static_cast<vtkReflectionFilter*>(p)->SetCenter(v);
}
API double vtkReflectionFilter_GetCenter(void* p) {
    return p ? static_cast<vtkReflectionFilter*>(p)->GetCenter() : 0;
}
API void vtkReflectionFilter_SetCopyInput(void* p, int v) {
    if (p) static_cast<vtkReflectionFilter*>(p)->SetCopyInput(v != 0);
}
API int vtkReflectionFilter_GetCopyInput(void* p) {
    return p ? static_cast<vtkReflectionFilter*>(p)->GetCopyInput() : 0;
}
API void vtkReflectionFilter_SetFlipAllInputArrays(void* p, int v) {
    if (p) static_cast<vtkReflectionFilter*>(p)->SetFlipAllInputArrays(v != 0);
}
API int vtkReflectionFilter_GetFlipAllInputArrays(void* p) {
    return p ? static_cast<vtkReflectionFilter*>(p)->GetFlipAllInputArrays() : 0;
}
}
#undef API
