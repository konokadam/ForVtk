#include <vtkActor.h>
#include <vtkCellPicker.h>
#include <vtkRenderer.h>
#include <algorithm>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkCellPicker_New() {
    return vtkCellPicker::New();
}

FV_API void vtkCellPicker_SetTolerance(void* p, double value) {
    if (p) static_cast<vtkCellPicker*>(p)->SetTolerance(value);
}

FV_API int vtkCellPicker_Pick(void* p, double x, double y, double z, void* renderer) {
    if (!p || !renderer) return 0;
    return static_cast<vtkCellPicker*>(p)->Pick(x, y, z, static_cast<vtkRenderer*>(renderer));
}

FV_API long long vtkCellPicker_GetCellId(void* p) {
    if (!p) return -1;
    return static_cast<long long>(static_cast<vtkCellPicker*>(p)->GetCellId());
}

FV_API void vtkCellPicker_GetPickPosition(void* p, double* xyz) {
    if (p && xyz) std::copy_n(static_cast<vtkCellPicker*>(p)->GetPickPosition(), 3, xyz);
}
}

extern "C" FV_API void* vtkCellPicker_GetActor(void* p) {
    auto* a = p ? static_cast<vtkCellPicker*>(p)->GetActor() : nullptr;
    if (a) a->Register(nullptr);
    return a;
}

extern "C" FV_API void vtkCellPicker_GetPCoords(void* p, double* xyz) {
    if (p && xyz) std::copy_n(static_cast<vtkCellPicker*>(p)->GetPCoords(), 3, xyz);
}
