#include <vtkActor.h>
#include <vtkPointPicker.h>
#include <vtkRenderer.h>
#include <algorithm>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkPointPicker_New() {
    return vtkPointPicker::New();
}

FV_API void vtkPointPicker_SetTolerance(void* p, double value) {
    if (p) static_cast<vtkPointPicker*>(p)->SetTolerance(value);
}

FV_API int vtkPointPicker_Pick(void* p, double x, double y, double z, void* renderer) {
    if (!p || !renderer) return 0;
    return static_cast<vtkPointPicker*>(p)->Pick(x, y, z, static_cast<vtkRenderer*>(renderer));
}

FV_API long long vtkPointPicker_GetPointId(void* p) {
    if (!p) return -1;
    return static_cast<long long>(static_cast<vtkPointPicker*>(p)->GetPointId());
}

FV_API void vtkPointPicker_GetPickPosition(void* p, double* xyz) {
    if (p && xyz) std::copy_n(static_cast<vtkPointPicker*>(p)->GetPickPosition(), 3, xyz);
}
}

extern "C" FV_API void* vtkPointPicker_GetActor(void* p) {
    auto* a = p ? static_cast<vtkPointPicker*>(p)->GetActor() : nullptr;
    if (a) a->Register(nullptr);
    return a;
}
