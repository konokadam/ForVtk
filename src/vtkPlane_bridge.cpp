#include <vtkPlane.h>

extern "C" __declspec(dllexport) void* vtkPlane_New()
{
    return static_cast<vtkImplicitFunction*>(vtkPlane::New());
}

extern "C" __declspec(dllexport) void vtkPlane_SetOrigin(void* p, const double* v)
{
    if (p) static_cast<vtkPlane*>(static_cast<vtkImplicitFunction*>(p))->SetOrigin(v);
}

extern "C" __declspec(dllexport) void vtkPlane_GetOrigin(void* p, double* v)
{
    if (p) {
        const double* q = static_cast<vtkPlane*>(static_cast<vtkImplicitFunction*>(p))->GetOrigin();
        for (int i = 0; i < 3; ++i) v[i] = q[i];
    }
}

extern "C" __declspec(dllexport) void vtkPlane_SetNormal(void* p, const double* v)
{
    if (p) static_cast<vtkPlane*>(static_cast<vtkImplicitFunction*>(p))->SetNormal(v);
}

extern "C" __declspec(dllexport) void vtkPlane_GetNormal(void* p, double* v)
{
    if (p) {
        const double* q = static_cast<vtkPlane*>(static_cast<vtkImplicitFunction*>(p))->GetNormal();
        for (int i = 0; i < 3; ++i) v[i] = q[i];
    }
}
