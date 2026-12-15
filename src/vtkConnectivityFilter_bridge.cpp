#include <vtkConnectivityFilter.h>
#include <vtkPolyData.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkConnectivityFilter_New() {
    return vtkConnectivityFilter::New();
}

FV_API void vtkConnectivityFilter_SetInputData(void* filter, void* data) {
    auto* input = vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkConnectivityFilter*>(filter)->SetInputData(input);
}

FV_API void vtkConnectivityFilter_Update(void* filter) {
    if (filter) static_cast<vtkConnectivityFilter*>(filter)->Update();
}

FV_API void* vtkConnectivityFilter_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = vtkPolyData::SafeDownCast(
        static_cast<vtkConnectivityFilter*>(filter)->GetOutputDataObject(0));
    if (output) output->Register(nullptr);
    return output;
}

FV_API void vtkConnectivityFilter_SetColorRegions(void* filter, int enabled) {
    if (filter) static_cast<vtkConnectivityFilter*>(filter)->SetColorRegions(enabled != 0);
}

FV_API int vtkConnectivityFilter_GetColorRegions(void* filter) {
    return filter && static_cast<vtkConnectivityFilter*>(filter)->GetColorRegions() ? 1 : 0;
}

FV_API void vtkConnectivityFilter_ColorRegionsOn(void* filter) {
    if (filter) static_cast<vtkConnectivityFilter*>(filter)->ColorRegionsOn();
}

FV_API void vtkConnectivityFilter_ColorRegionsOff(void* filter) {
    if (filter) static_cast<vtkConnectivityFilter*>(filter)->ColorRegionsOff();
}

FV_API void vtkConnectivityFilter_SetExtractionModeToAllRegions(void* filter) {
    if (filter) static_cast<vtkConnectivityFilter*>(filter)->SetExtractionModeToAllRegions();
}

FV_API void vtkConnectivityFilter_SetExtractionModeToLargestRegion(void* filter) {
    if (filter) static_cast<vtkConnectivityFilter*>(filter)->SetExtractionModeToLargestRegion();
}

FV_API int vtkConnectivityFilter_GetNumberOfExtractedRegions(void* filter) {
    return filter ? static_cast<vtkConnectivityFilter*>(filter)->GetNumberOfExtractedRegions() : 0;
}
}
