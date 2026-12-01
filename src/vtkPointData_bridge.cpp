#define API __declspec(dllexport)
// RC3-D6: native vtkPointData::SetActiveScalars bridge.
#include <vtkPointData.h>
extern "C" {
API int fv_rc3d6_pointdata_set_active_scalars(void* p, const char* name) {
    if (!p || !name) return -1;
    return static_cast<vtkPointData*>(p)->SetActiveScalars(name);
}
}
