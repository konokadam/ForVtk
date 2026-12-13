#include <vtkPolyDataNormals.h>
#include <vtkPolyData.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkPolyDataNormals_New() {
    return vtkPolyDataNormals::New();
}

FV_API void vtkPolyDataNormals_SetInputData(void* filter, void* data) {
    auto* input = vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkPolyDataNormals*>(filter)->SetInputData(input);
}

FV_API void vtkPolyDataNormals_Update(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->Update();
}

FV_API void* vtkPolyDataNormals_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = static_cast<vtkPolyDataNormals*>(filter)->GetOutput();
    if (output) output->Register(nullptr);
    return output;
}

FV_API void vtkPolyDataNormals_SetComputePointNormals(void* filter, int enabled) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->SetComputePointNormals(enabled != 0);
}

FV_API void vtkPolyDataNormals_SetComputeCellNormals(void* filter, int enabled) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->SetComputeCellNormals(enabled != 0);
}

FV_API void vtkPolyDataNormals_SetSplitting(void* filter, int enabled) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->SetSplitting(enabled != 0);
}

FV_API void vtkPolyDataNormals_SetFeatureAngle(void* filter, double angle) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->SetFeatureAngle(angle);
}

FV_API double vtkPolyDataNormals_GetFeatureAngle(void* filter) {
    return filter ? static_cast<vtkPolyDataNormals*>(filter)->GetFeatureAngle() : 0.0;
}

FV_API void vtkPolyDataNormals_SetFlipNormals(void* filter, int enabled) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->SetFlipNormals(enabled != 0);
}

FV_API int vtkPolyDataNormals_GetFlipNormals(void* filter) {
    return filter && static_cast<vtkPolyDataNormals*>(filter)->GetFlipNormals() ? 1 : 0;
}

FV_API void vtkPolyDataNormals_FlipNormalsOn(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->FlipNormalsOn();
}

FV_API void vtkPolyDataNormals_FlipNormalsOff(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->FlipNormalsOff();
}

FV_API void vtkPolyDataNormals_SetAutoOrientNormals(void* filter, int enabled) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->SetAutoOrientNormals(enabled != 0);
}

FV_API int vtkPolyDataNormals_GetAutoOrientNormals(void* filter) {
    return filter && static_cast<vtkPolyDataNormals*>(filter)->GetAutoOrientNormals() ? 1 : 0;
}

FV_API void vtkPolyDataNormals_AutoOrientNormalsOn(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->AutoOrientNormalsOn();
}

FV_API void vtkPolyDataNormals_AutoOrientNormalsOff(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->AutoOrientNormalsOff();
}

FV_API void vtkPolyDataNormals_SetConsistency(void* filter, int enabled) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->SetConsistency(enabled != 0);
}

FV_API int vtkPolyDataNormals_GetConsistency(void* filter) {
    return filter && static_cast<vtkPolyDataNormals*>(filter)->GetConsistency() ? 1 : 0;
}

FV_API void vtkPolyDataNormals_ConsistencyOn(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->ConsistencyOn();
}

FV_API void vtkPolyDataNormals_ConsistencyOff(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->ConsistencyOff();
}

FV_API void vtkPolyDataNormals_SetNonManifoldTraversal(void* filter, int enabled) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->SetNonManifoldTraversal(enabled != 0);
}

FV_API int vtkPolyDataNormals_GetNonManifoldTraversal(void* filter) {
    return filter && static_cast<vtkPolyDataNormals*>(filter)->GetNonManifoldTraversal() ? 1 : 0;
}

FV_API void vtkPolyDataNormals_NonManifoldTraversalOn(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->NonManifoldTraversalOn();
}

FV_API void vtkPolyDataNormals_NonManifoldTraversalOff(void* filter) {
    if (filter) static_cast<vtkPolyDataNormals*>(filter)->NonManifoldTraversalOff();
}
}
