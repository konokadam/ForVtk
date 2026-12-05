#include <vtkClipDataSet.h>
#include <vtkUnstructuredGrid.h>
#include <vtkImplicitFunction.h>
#define API __declspec(dllexport)
extern "C" {
API void vtkClipDataSet_SetClipFunction(void* p, void* f) {
    if (p) static_cast<vtkClipDataSet*>(p)->SetClipFunction(static_cast<vtkImplicitFunction*>(f));
}
API void* vtkClipDataSet_New() { return vtkClipDataSet::New(); }
API void vtkClipDataSet_SetInputData(void* p, void* d) {
    if (p && d) static_cast<vtkClipDataSet*>(p)->SetInputData(static_cast<vtkUnstructuredGrid*>(d));
}
API void vtkClipDataSet_SetInputArrayToProcess(void* p, int i, int port, int connection, int association, const char* name) {
    if (p && name && *name && i >= 0 && port >= 0 && connection >= 0)
        static_cast<vtkClipDataSet*>(p)->SetInputArrayToProcess(i, port, connection, association, name);
}
API void vtkClipDataSet_Update(void* p) { if (p) static_cast<vtkClipDataSet*>(p)->Update(); }
API void* vtkClipDataSet_GetOutput(void* p) {
    if (!p) return nullptr;
    auto* out = static_cast<vtkClipDataSet*>(p)->GetOutput();
    if (out) out->Register(nullptr);
    return out;
}
API void vtkClipDataSet_SetValue(void* p, double v) {
    if (p) static_cast<vtkClipDataSet*>(p)->SetValue(v);
}
API double vtkClipDataSet_GetValue(void* p) {
    return p ? static_cast<vtkClipDataSet*>(p)->GetValue() : 0;
}
API void vtkClipDataSet_SetInsideOut(void* p, int v) {
    if (p) static_cast<vtkClipDataSet*>(p)->SetInsideOut(v != 0);
}
API int vtkClipDataSet_GetInsideOut(void* p) {
    return p && static_cast<vtkClipDataSet*>(p)->GetInsideOut() ? 1 : 0;
}
API void vtkClipDataSet_SetGenerateClipScalars(void* p, int v) {
    if (p) static_cast<vtkClipDataSet*>(p)->SetGenerateClipScalars(v != 0);
}
API int vtkClipDataSet_GetGenerateClipScalars(void* p) {
    return p && static_cast<vtkClipDataSet*>(p)->GetGenerateClipScalars() ? 1 : 0;
}
API void vtkClipDataSet_SetGenerateClippedOutput(void* p, int v) {
    if (p) static_cast<vtkClipDataSet*>(p)->SetGenerateClippedOutput(v != 0);
}
API int vtkClipDataSet_GetGenerateClippedOutput(void* p) {
    return p && static_cast<vtkClipDataSet*>(p)->GetGenerateClippedOutput() ? 1 : 0;
}
API void* vtkClipDataSet_GetClippedOutput(void* p) {
    if (!p) return nullptr;
    auto* filter = static_cast<vtkClipDataSet*>(p);
    if (!filter->GetGenerateClippedOutput()) return nullptr;
    auto* out = filter->GetClippedOutput();
    if (out) out->Register(nullptr);
    return out;
}
API void vtkClipDataSet_SetUseValueAsOffset(void* p, int v) {
    if (p) static_cast<vtkClipDataSet*>(p)->SetUseValueAsOffset(v != 0);
}
API int vtkClipDataSet_GetUseValueAsOffset(void* p) {
    return p ? static_cast<vtkClipDataSet*>(p)->GetUseValueAsOffset() : 0;
}
API void vtkClipDataSet_SetStableClipNonLinear(void* p, int v) {
    if (p) static_cast<vtkClipDataSet*>(p)->SetStableClipNonLinear(v != 0);
}
API int vtkClipDataSet_GetStableClipNonLinear(void* p) {
    return p ? static_cast<vtkClipDataSet*>(p)->GetStableClipNonLinear() : 0;
}
API void vtkClipDataSet_SetOutputPointsPrecision(void* p, int v) {
    if (p) static_cast<vtkClipDataSet*>(p)->SetOutputPointsPrecision(v);
}
API int vtkClipDataSet_GetOutputPointsPrecision(void* p) {
    return p ? static_cast<vtkClipDataSet*>(p)->GetOutputPointsPrecision() : 0;
}
}
#undef API
