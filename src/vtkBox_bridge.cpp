#include <vtkBox.h>

extern "C" __declspec(dllexport) void* vtkBox_New()
{
    return static_cast<vtkImplicitFunction*>(vtkBox::New());
}

extern "C" __declspec(dllexport) void vtkBox_SetBounds(void* p, const double* v)
{
    if (p) static_cast<vtkBox*>(static_cast<vtkImplicitFunction*>(p))->SetBounds(v);
}

extern "C" __declspec(dllexport) void vtkBox_GetBounds(void* p, double* v)
{
    if (p) {
        const double* q = static_cast<vtkBox*>(static_cast<vtkImplicitFunction*>(p))->GetBounds();
        for (int i = 0; i < 6; ++i) v[i] = q[i];
    }
}
