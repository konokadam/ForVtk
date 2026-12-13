#include <vtkFeatureEdges.h>
#include <vtkPolyData.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkFeatureEdges_New() {
    return vtkFeatureEdges::New();
}

FV_API void vtkFeatureEdges_SetInputData(void* filter, void* data) {
    auto* input = vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkFeatureEdges*>(filter)->SetInputData(input);
}

FV_API void vtkFeatureEdges_Update(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->Update();
}

FV_API void* vtkFeatureEdges_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = static_cast<vtkFeatureEdges*>(filter)->GetOutput();
    if (output) output->Register(nullptr);
    return output;
}

FV_API void vtkFeatureEdges_SetFeatureAngle(void* filter, double angle) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->SetFeatureAngle(angle);
}

FV_API double vtkFeatureEdges_GetFeatureAngle(void* filter) {
    return filter ? static_cast<vtkFeatureEdges*>(filter)->GetFeatureAngle() : 0.0;
}

FV_API void vtkFeatureEdges_SetBoundaryEdges(void* filter, int enabled) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->SetBoundaryEdges(enabled != 0);
}

FV_API int vtkFeatureEdges_GetBoundaryEdges(void* filter) {
    return filter && static_cast<vtkFeatureEdges*>(filter)->GetBoundaryEdges() ? 1 : 0;
}

FV_API void vtkFeatureEdges_BoundaryEdgesOn(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->BoundaryEdgesOn();
}

FV_API void vtkFeatureEdges_BoundaryEdgesOff(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->BoundaryEdgesOff();
}

FV_API void vtkFeatureEdges_SetFeatureEdges(void* filter, int enabled) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->SetFeatureEdges(enabled != 0);
}

FV_API int vtkFeatureEdges_GetFeatureEdges(void* filter) {
    return filter && static_cast<vtkFeatureEdges*>(filter)->GetFeatureEdges() ? 1 : 0;
}

FV_API void vtkFeatureEdges_FeatureEdgesOn(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->FeatureEdgesOn();
}

FV_API void vtkFeatureEdges_FeatureEdgesOff(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->FeatureEdgesOff();
}

FV_API void vtkFeatureEdges_SetManifoldEdges(void* filter, int enabled) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->SetManifoldEdges(enabled != 0);
}

FV_API int vtkFeatureEdges_GetManifoldEdges(void* filter) {
    return filter && static_cast<vtkFeatureEdges*>(filter)->GetManifoldEdges() ? 1 : 0;
}

FV_API void vtkFeatureEdges_ManifoldEdgesOn(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->ManifoldEdgesOn();
}

FV_API void vtkFeatureEdges_ManifoldEdgesOff(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->ManifoldEdgesOff();
}

FV_API void vtkFeatureEdges_SetNonManifoldEdges(void* filter, int enabled) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->SetNonManifoldEdges(enabled != 0);
}

FV_API int vtkFeatureEdges_GetNonManifoldEdges(void* filter) {
    return filter && static_cast<vtkFeatureEdges*>(filter)->GetNonManifoldEdges() ? 1 : 0;
}

FV_API void vtkFeatureEdges_NonManifoldEdgesOn(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->NonManifoldEdgesOn();
}

FV_API void vtkFeatureEdges_NonManifoldEdgesOff(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->NonManifoldEdgesOff();
}

FV_API void vtkFeatureEdges_SetColoring(void* filter, int enabled) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->SetColoring(enabled != 0);
}

FV_API int vtkFeatureEdges_GetColoring(void* filter) {
    return filter && static_cast<vtkFeatureEdges*>(filter)->GetColoring() ? 1 : 0;
}

FV_API void vtkFeatureEdges_ColoringOn(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->ColoringOn();
}

FV_API void vtkFeatureEdges_ColoringOff(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->ColoringOff();
}

FV_API void vtkFeatureEdges_ExtractAllEdgeTypesOn(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->ExtractAllEdgeTypesOn();
}

FV_API void vtkFeatureEdges_ExtractAllEdgeTypesOff(void* filter) {
    if (filter) static_cast<vtkFeatureEdges*>(filter)->ExtractAllEdgeTypesOff();
}

}
