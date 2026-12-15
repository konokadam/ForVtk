#include <vtkMassProperties.h>
#include <vtkPolyData.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkMassProperties_New() {
    return vtkMassProperties::New();
}

FV_API void vtkMassProperties_SetInputData(void* filter, void* data) {
    auto* input = vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkMassProperties*>(filter)->SetInputData(input);
}

FV_API void vtkMassProperties_Update(void* filter) {
    if (filter) static_cast<vtkMassProperties*>(filter)->Update();
}

FV_API double vtkMassProperties_GetSurfaceArea(void* filter) {
    return filter ? static_cast<vtkMassProperties*>(filter)->GetSurfaceArea() : 0.0;
}

FV_API double vtkMassProperties_GetVolume(void* filter) {
    return filter ? static_cast<vtkMassProperties*>(filter)->GetVolume() : 0.0;
}

FV_API double vtkMassProperties_GetVolumeProjected(void* filter) {
    return filter ? static_cast<vtkMassProperties*>(filter)->GetVolumeProjected() : 0.0;
}

FV_API double vtkMassProperties_GetVolumeX(void* filter) {
    return filter ? static_cast<vtkMassProperties*>(filter)->GetVolumeX() : 0.0;
}

FV_API double vtkMassProperties_GetVolumeY(void* filter) {
    return filter ? static_cast<vtkMassProperties*>(filter)->GetVolumeY() : 0.0;
}

FV_API double vtkMassProperties_GetVolumeZ(void* filter) {
    return filter ? static_cast<vtkMassProperties*>(filter)->GetVolumeZ() : 0.0;
}

FV_API double vtkMassProperties_GetMinCellArea(void* filter) {
    return filter ? static_cast<vtkMassProperties*>(filter)->GetMinCellArea() : 0.0;
}

FV_API double vtkMassProperties_GetMaxCellArea(void* filter) {
    return filter ? static_cast<vtkMassProperties*>(filter)->GetMaxCellArea() : 0.0;
}

}
