#include <vtkGradientFilter.h>
#include <vtkUnstructuredGrid.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkGradientFilter_New() {
    return vtkGradientFilter::New();
}

FV_API void vtkGradientFilter_SetInputData(void* filter, void* data) {
    auto* input = vtkUnstructuredGrid::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkGradientFilter*>(filter)->SetInputData(input);
}

FV_API void vtkGradientFilter_SetComputeDivergence(void* filter, int enabled) {
    if (filter) static_cast<vtkGradientFilter*>(filter)->SetComputeDivergence(enabled != 0);
}

FV_API void vtkGradientFilter_SetComputeVorticity(void* filter, int enabled) {
    if (filter) static_cast<vtkGradientFilter*>(filter)->SetComputeVorticity(enabled != 0);
}
FV_API void vtkGradientFilter_SetComputeQCriterion(void* filter, int enabled) {
    if (filter) static_cast<vtkGradientFilter*>(filter)->SetComputeQCriterion(enabled != 0);
}

FV_API void vtkGradientFilter_Update(void* filter) {
    if (filter) static_cast<vtkGradientFilter*>(filter)->Update();
}

FV_API void* vtkGradientFilter_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = vtkUnstructuredGrid::SafeDownCast(static_cast<vtkGradientFilter*>(filter)->GetOutputDataObject(0));
    if (output) output->Register(nullptr);
    return output;
}

FV_API void vtkGradientFilter_SetInputScalars(void* filter, int association, const char* name) {
    if (filter && name) static_cast<vtkGradientFilter*>(filter)->SetInputScalars(association, name);
}

FV_API void vtkGradientFilter_SetResultArrayName(void* filter, const char* name) {
    if (filter && name) static_cast<vtkGradientFilter*>(filter)->SetResultArrayName(name);
}
}
