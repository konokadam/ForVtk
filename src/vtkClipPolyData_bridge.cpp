#include <vtkClipPolyData.h>
#include <vtkPolyData.h>
#include <vtkImplicitFunction.h>
#define API __declspec(dllexport)
extern "C" {
API void vtkClipPolyData_SetClipFunction(void* p, void* f) {
    if (p) static_cast<vtkClipPolyData*>(p)->SetClipFunction(static_cast<vtkImplicitFunction*>(f));
}
API void* vtkClipPolyData_New() { return vtkClipPolyData::New(); }
API void vtkClipPolyData_SetInputData(void* p, void* d) {
    if (p && d) static_cast<vtkClipPolyData*>(p)->SetInputData(static_cast<vtkPolyData*>(d));
}
API void vtkClipPolyData_SetInputArrayToProcess(void* p, int i, int port, int connection, int association, const char* name) {
    if (p && name && *name && i >= 0 && port >= 0 && connection >= 0)
        static_cast<vtkClipPolyData*>(p)->SetInputArrayToProcess(i, port, connection, association, name);
}
API void vtkClipPolyData_Update(void* p) { if (p) static_cast<vtkClipPolyData*>(p)->Update(); }
API void* vtkClipPolyData_GetOutput(void* p) {
    if (!p) return nullptr;
    auto* out = static_cast<vtkClipPolyData*>(p)->GetOutput();
    if (out) out->Register(nullptr);
    return out;
}
API void vtkClipPolyData_SetValue(void* p, double v) {
    if (p) static_cast<vtkClipPolyData*>(p)->SetValue(v);
}
API double vtkClipPolyData_GetValue(void* p) {
    return p ? static_cast<vtkClipPolyData*>(p)->GetValue() : 0;
}
API void vtkClipPolyData_SetInsideOut(void* p, int v) {
    if (p) static_cast<vtkClipPolyData*>(p)->SetInsideOut(v != 0);
}
API int vtkClipPolyData_GetInsideOut(void* p) {
    return p && static_cast<vtkClipPolyData*>(p)->GetInsideOut() ? 1 : 0;
}
API void vtkClipPolyData_SetGenerateClipScalars(void* p, int v) {
    if (p) static_cast<vtkClipPolyData*>(p)->SetGenerateClipScalars(v != 0);
}
API int vtkClipPolyData_GetGenerateClipScalars(void* p) {
    return p && static_cast<vtkClipPolyData*>(p)->GetGenerateClipScalars() ? 1 : 0;
}
API void vtkClipPolyData_SetGenerateClippedOutput(void* p, int v) {
    if (p) static_cast<vtkClipPolyData*>(p)->SetGenerateClippedOutput(v != 0);
}
API int vtkClipPolyData_GetGenerateClippedOutput(void* p) {
    return p && static_cast<vtkClipPolyData*>(p)->GetGenerateClippedOutput() ? 1 : 0;
}
API void* vtkClipPolyData_GetClippedOutput(void* p) {
    if (!p) return nullptr;
    auto* filter = static_cast<vtkClipPolyData*>(p);
    if (!filter->GetGenerateClippedOutput()) return nullptr;
    auto* out = filter->GetClippedOutput();
    if (out) out->Register(nullptr);
    return out;
}
API void vtkClipPolyData_SetOutputPointsPrecision(void* p, int v) {
    if (p) static_cast<vtkClipPolyData*>(p)->SetOutputPointsPrecision(v);
}
API int vtkClipPolyData_GetOutputPointsPrecision(void* p) {
    return p ? static_cast<vtkClipPolyData*>(p)->GetOutputPointsPrecision() : 0;
}
}
#undef API
