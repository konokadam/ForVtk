#include <vtkSphere.h>

extern "C" __declspec(dllexport) void* vtkSphere_New()
{
    return static_cast<vtkImplicitFunction*>(vtkSphere::New());
}

extern "C" __declspec(dllexport) void vtkSphere_SetCenter(void* p, const double* v)
{
    if (p) static_cast<vtkSphere*>(static_cast<vtkImplicitFunction*>(p))->SetCenter(v);
}

extern "C" __declspec(dllexport) void vtkSphere_GetCenter(void* p, double* v)
{
    if (p) {
        const double* q = static_cast<vtkSphere*>(static_cast<vtkImplicitFunction*>(p))->GetCenter();
        for (int i = 0; i < 3; ++i) v[i] = q[i];
    }
}

extern "C" __declspec(dllexport) void vtkSphere_SetRadius(void* p, double v)
{
    if (p) static_cast<vtkSphere*>(static_cast<vtkImplicitFunction*>(p))->SetRadius(v);
}

extern "C" __declspec(dllexport) void vtkSphere_GetRadius(void* p, double* v)
{
    if (p) {
        *v = static_cast<vtkSphere*>(static_cast<vtkImplicitFunction*>(p))->GetRadius();
    }
}
