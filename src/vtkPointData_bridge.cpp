#define API __declspec(dllexport)
// native vtkPointData::SetActiveScalars bridge.
#include <vtkPointData.h>
extern "C" {
API int vtkPointData_SetActiveScalars(void* p, const char* name) {
    if (!p || !name) return -1;
    return static_cast<vtkPointData*>(p)->SetActiveScalars(name);
}
}
