#include <vtkMeshQuality.h>
#include <vtkUnstructuredGrid.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkMeshQuality_New() {
    return vtkMeshQuality::New();
}

FV_API void vtkMeshQuality_SetInputData(void* filter, void* data) {
    auto* input = vtkUnstructuredGrid::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkMeshQuality*>(filter)->SetInputData(input);
}

FV_API void vtkMeshQuality_Update(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->Update();
}

FV_API void* vtkMeshQuality_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = vtkUnstructuredGrid::SafeDownCast(
        static_cast<vtkMeshQuality*>(filter)->GetOutputDataObject(0));
    if (output) output->Register(nullptr);
    return output;
}

FV_API void vtkMeshQuality_SetSaveCellQuality(void* filter, int enabled) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetSaveCellQuality(enabled != 0);
}

FV_API int vtkMeshQuality_GetSaveCellQuality(void* filter) {
    return filter && static_cast<vtkMeshQuality*>(filter)->GetSaveCellQuality() ? 1 : 0;
}

FV_API void vtkMeshQuality_SaveCellQualityOn(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SaveCellQualityOn();
}

FV_API void vtkMeshQuality_SaveCellQualityOff(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SaveCellQualityOff();
}

FV_API void vtkMeshQuality_SetTriangleQualityMeasureToArea(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetTriangleQualityMeasureToArea();
}

FV_API void vtkMeshQuality_SetQuadQualityMeasureToArea(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetQuadQualityMeasureToArea();
}

FV_API void vtkMeshQuality_SetTriangleQualityMeasureToAspectRatio(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetTriangleQualityMeasureToAspectRatio();
}

FV_API void vtkMeshQuality_SetQuadQualityMeasureToAspectRatio(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetQuadQualityMeasureToAspectRatio();
}

FV_API void vtkMeshQuality_SetTriangleQualityMeasureToEquiangleSkew(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetTriangleQualityMeasureToEquiangleSkew();
}

FV_API void vtkMeshQuality_SetQuadQualityMeasureToSkew(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetQuadQualityMeasureToSkew();
}

FV_API void vtkMeshQuality_SetHexQualityMeasureToVolume(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetHexQualityMeasureToVolume();
}

FV_API void vtkMeshQuality_SetHexQualityMeasureToScaledJacobian(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetHexQualityMeasureToScaledJacobian();
}

FV_API void vtkMeshQuality_SetTetQualityMeasureToVolume(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetTetQualityMeasureToVolume();
}

FV_API void vtkMeshQuality_SetTetQualityMeasureToScaledJacobian(void* filter) {
    if (filter) static_cast<vtkMeshQuality*>(filter)->SetTetQualityMeasureToScaledJacobian();
}

}
