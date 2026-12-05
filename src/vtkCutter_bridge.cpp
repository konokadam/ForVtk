#include <vtkCutter.h>
#include <vtkDataSet.h>
#include <vtkImplicitFunction.h>
#include <vtkPolyData.h>
#include <cstdint>

#define API __declspec(dllexport)
extern "C" {
API void* vtkCutter_New() { return vtkCutter::New(); }
API void vtkCutter_SetInputData(void* p, void* d) {
    if (p && d) static_cast<vtkCutter*>(p)->SetInputData(static_cast<vtkDataSet*>(d));
}
API void vtkCutter_SetCutFunction(void* p, void* f) {
    if (p) static_cast<vtkCutter*>(p)->SetCutFunction(static_cast<vtkImplicitFunction*>(f));
}
API void vtkCutter_SetValue(void* p, int i, double v) {
    if (p && i >= 0) static_cast<vtkCutter*>(p)->SetValue(i, v);
}
API double vtkCutter_GetValue(void* p, int i) {
    if (!p || i < 0) return 0.0;
    auto* cutter = static_cast<vtkCutter*>(p);
    return i < cutter->GetNumberOfContours() ? cutter->GetValue(i) : 0.0;
}
API void vtkCutter_SetNumberOfContours(void* p, int n) {
    if (p && n >= 0) static_cast<vtkCutter*>(p)->SetNumberOfContours(n);
}
API std::int64_t vtkCutter_GetNumberOfContours(void* p) {
    return p ? static_cast<std::int64_t>(static_cast<vtkCutter*>(p)->GetNumberOfContours()) : 0;
}
API void vtkCutter_Update(void* p) {
    if (p) static_cast<vtkCutter*>(p)->Update();
}
API void* vtkCutter_GetOutput(void* p) {
    if (!p) return nullptr;
    auto* out = static_cast<vtkCutter*>(p)->GetOutput();
    if (out) out->Register(nullptr);
    return out;
}
API void vtkCutter_SetGenerateTriangles(void* p, int v) {
    if (p) static_cast<vtkCutter*>(p)->SetGenerateTriangles(v != 0);
}
API int vtkCutter_GetGenerateTriangles(void* p) {
    return p ? static_cast<vtkCutter*>(p)->GetGenerateTriangles() : 0;
}
API void vtkCutter_SetGenerateCutScalars(void* p, int v) {
    if (p) static_cast<vtkCutter*>(p)->SetGenerateCutScalars(v != 0);
}
API int vtkCutter_GetGenerateCutScalars(void* p) {
    return p ? static_cast<vtkCutter*>(p)->GetGenerateCutScalars() : 0;
}
API void vtkCutter_SetSortBy(void* p, int v) {
    if (p) static_cast<vtkCutter*>(p)->SetSortBy(v);
}
API int vtkCutter_GetSortBy(void* p) {
    return p ? static_cast<vtkCutter*>(p)->GetSortBy() : 0;
}
API void vtkCutter_SetOutputPointsPrecision(void* p, int v) {
    if (p) static_cast<vtkCutter*>(p)->SetOutputPointsPrecision(v);
}
API int vtkCutter_GetOutputPointsPrecision(void* p) {
    return p ? static_cast<vtkCutter*>(p)->GetOutputPointsPrecision() : 0;
}
API void vtkCutter_GenerateValues(void* p, int n, double lo, double hi) {
    if (p && n >= 0) static_cast<vtkCutter*>(p)->GenerateValues(n, lo, hi);
}
}
#undef API
