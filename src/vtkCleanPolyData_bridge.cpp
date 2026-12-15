#include <vtkCleanPolyData.h>
#include <vtkPolyData.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkCleanPolyData_New() {
    return vtkCleanPolyData::New();
}

FV_API void vtkCleanPolyData_SetInputData(void* filter, void* data) {
    auto* input = vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkCleanPolyData*>(filter)->SetInputData(input);
}

FV_API void vtkCleanPolyData_Update(void* filter) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->Update();
}

FV_API void* vtkCleanPolyData_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = static_cast<vtkCleanPolyData*>(filter)->GetOutput();
    if (output) output->Register(nullptr);
    return output;
}

FV_API void vtkCleanPolyData_SetTolerance(void* filter, double tolerance) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->SetTolerance(tolerance);
}

FV_API double vtkCleanPolyData_GetTolerance(void* filter) {
    return filter ? static_cast<vtkCleanPolyData*>(filter)->GetTolerance() : 0.0;
}

FV_API void vtkCleanPolyData_SetAbsoluteTolerance(void* filter, double absolute_tolerance) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->SetAbsoluteTolerance(absolute_tolerance);
}

FV_API double vtkCleanPolyData_GetAbsoluteTolerance(void* filter) {
    return filter ? static_cast<vtkCleanPolyData*>(filter)->GetAbsoluteTolerance() : 0.0;
}

FV_API void vtkCleanPolyData_SetPointMerging(void* filter, int enabled) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->SetPointMerging(enabled != 0);
}

FV_API int vtkCleanPolyData_GetPointMerging(void* filter) {
    return filter && static_cast<vtkCleanPolyData*>(filter)->GetPointMerging() ? 1 : 0;
}

FV_API void vtkCleanPolyData_PointMergingOn(void* filter) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->PointMergingOn();
}

FV_API void vtkCleanPolyData_PointMergingOff(void* filter) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->PointMergingOff();
}

FV_API void vtkCleanPolyData_SetToleranceIsAbsolute(void* filter, int enabled) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->SetToleranceIsAbsolute(enabled != 0);
}

FV_API int vtkCleanPolyData_GetToleranceIsAbsolute(void* filter) {
    return filter && static_cast<vtkCleanPolyData*>(filter)->GetToleranceIsAbsolute() ? 1 : 0;
}

FV_API void vtkCleanPolyData_ToleranceIsAbsoluteOn(void* filter) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->ToleranceIsAbsoluteOn();
}

FV_API void vtkCleanPolyData_ToleranceIsAbsoluteOff(void* filter) {
    if (filter) static_cast<vtkCleanPolyData*>(filter)->ToleranceIsAbsoluteOff();
}

}
