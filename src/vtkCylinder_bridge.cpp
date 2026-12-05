#include <vtkCylinder.h>

extern "C" __declspec(dllexport) void* vtkCylinder_New()
{
    return static_cast<vtkImplicitFunction*>(vtkCylinder::New());
}

extern "C" __declspec(dllexport) void vtkCylinder_SetCenter(void* p, const double* v)
{
    if (p) static_cast<vtkCylinder*>(static_cast<vtkImplicitFunction*>(p))->SetCenter(v);
}

extern "C" __declspec(dllexport) void vtkCylinder_GetCenter(void* p, double* v)
{
    if (p) {
        const double* q = static_cast<vtkCylinder*>(static_cast<vtkImplicitFunction*>(p))->GetCenter();
        for (int i = 0; i < 3; ++i) v[i] = q[i];
    }
}

extern "C" __declspec(dllexport) void vtkCylinder_SetRadius(void* p, double v)
{
    if (p) static_cast<vtkCylinder*>(static_cast<vtkImplicitFunction*>(p))->SetRadius(v);
}

extern "C" __declspec(dllexport) void vtkCylinder_GetRadius(void* p, double* v)
{
    if (p) {
        *v = static_cast<vtkCylinder*>(static_cast<vtkImplicitFunction*>(p))->GetRadius();
    }
}

extern "C" __declspec(dllexport) void vtkCylinder_SetAxis(void* p, const double* v)
{
    if (p) static_cast<vtkCylinder*>(static_cast<vtkImplicitFunction*>(p))->SetAxis(v[0], v[1], v[2]);
}

extern "C" __declspec(dllexport) void vtkCylinder_GetAxis(void* p, double* v)
{
    if (p) {
        const double* q = static_cast<vtkCylinder*>(static_cast<vtkImplicitFunction*>(p))->GetAxis();
        for (int i = 0; i < 3; ++i) v[i] = q[i];
    }
}
