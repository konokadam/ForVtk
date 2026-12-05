#include <vtkTableBasedClipDataSet.h>
#include <vtkUnstructuredGrid.h>
#include <vtkImplicitFunction.h>
#define API __declspec(dllexport)
extern "C" {
API void vtkTableBasedClipDataSet_SetClipFunction(void* p, void* f) {
    if (p) static_cast<vtkTableBasedClipDataSet*>(p)->SetClipFunction(static_cast<vtkImplicitFunction*>(f));
}
API void* vtkTableBasedClipDataSet_New() { return vtkTableBasedClipDataSet::New(); }
API void vtkTableBasedClipDataSet_SetInputData(void* p, void* d) {
    if (p && d) static_cast<vtkTableBasedClipDataSet*>(p)->SetInputData(static_cast<vtkUnstructuredGrid*>(d));
}
API void vtkTableBasedClipDataSet_SetInputArrayToProcess(void* p, int i, int port, int connection, int association, const char* name) {
    if (p && name && *name && i >= 0 && port >= 0 && connection >= 0)
        static_cast<vtkTableBasedClipDataSet*>(p)->SetInputArrayToProcess(i, port, connection, association, name);
}
API void vtkTableBasedClipDataSet_Update(void* p) { if (p) static_cast<vtkTableBasedClipDataSet*>(p)->Update(); }
API void* vtkTableBasedClipDataSet_GetOutput(void* p) {
    if (!p) return nullptr;
    auto* out = static_cast<vtkTableBasedClipDataSet*>(p)->GetOutput();
    if (out) out->Register(nullptr);
    return out;
}
API void vtkTableBasedClipDataSet_SetValue(void* p, double v) {
    if (p) static_cast<vtkTableBasedClipDataSet*>(p)->SetValue(v);
}
API double vtkTableBasedClipDataSet_GetValue(void* p) {
    return p ? static_cast<vtkTableBasedClipDataSet*>(p)->GetValue() : 0;
}
API void vtkTableBasedClipDataSet_SetInsideOut(void* p, int v) {
    if (p) static_cast<vtkTableBasedClipDataSet*>(p)->SetInsideOut(v != 0);
}
API int vtkTableBasedClipDataSet_GetInsideOut(void* p) {
    return p && static_cast<vtkTableBasedClipDataSet*>(p)->GetInsideOut() ? 1 : 0;
}
API void vtkTableBasedClipDataSet_SetGenerateClipScalars(void* p, int v) {
    if (p) static_cast<vtkTableBasedClipDataSet*>(p)->SetGenerateClipScalars(v != 0);
}
API int vtkTableBasedClipDataSet_GetGenerateClipScalars(void* p) {
    return p && static_cast<vtkTableBasedClipDataSet*>(p)->GetGenerateClipScalars() ? 1 : 0;
}
API void vtkTableBasedClipDataSet_SetGenerateClippedOutput(void* p, int v) {
    if (p) static_cast<vtkTableBasedClipDataSet*>(p)->SetGenerateClippedOutput(v != 0);
}
API int vtkTableBasedClipDataSet_GetGenerateClippedOutput(void* p) {
    return p && static_cast<vtkTableBasedClipDataSet*>(p)->GetGenerateClippedOutput() ? 1 : 0;
}
API void* vtkTableBasedClipDataSet_GetClippedOutput(void* p) {
    if (!p) return nullptr;
    auto* filter = static_cast<vtkTableBasedClipDataSet*>(p);
    if (!filter->GetGenerateClippedOutput()) return nullptr;
    auto* out = filter->GetClippedOutput();
    if (out) out->Register(nullptr);
    return out;
}
API void vtkTableBasedClipDataSet_SetUseValueAsOffset(void* p, int v) {
    if (p) static_cast<vtkTableBasedClipDataSet*>(p)->SetUseValueAsOffset(v != 0);
}
API int vtkTableBasedClipDataSet_GetUseValueAsOffset(void* p) {
    return p ? static_cast<vtkTableBasedClipDataSet*>(p)->GetUseValueAsOffset() : 0;
}
API void vtkTableBasedClipDataSet_SetGenerateClipPointTypes(void* p, int v) {
    if (p) static_cast<vtkTableBasedClipDataSet*>(p)->SetGenerateClipPointTypes(v != 0);
}
API int vtkTableBasedClipDataSet_GetGenerateClipPointTypes(void* p) {
    return p ? static_cast<vtkTableBasedClipDataSet*>(p)->GetGenerateClipPointTypes() : 0;
}
API void vtkTableBasedClipDataSet_SetOutputPointsPrecision(void* p, int v) {
    if (p) static_cast<vtkTableBasedClipDataSet*>(p)->SetOutputPointsPrecision(v);
}
API int vtkTableBasedClipDataSet_GetOutputPointsPrecision(void* p) {
    return p ? static_cast<vtkTableBasedClipDataSet*>(p)->GetOutputPointsPrecision() : 0;
}
}
#undef API
