#include <vtkImplicitBoolean.h>

extern "C" __declspec(dllexport) void* vtkImplicitBoolean_New()
{
    return static_cast<vtkImplicitFunction*>(vtkImplicitBoolean::New());
}

extern "C" __declspec(dllexport) void vtkImplicitBoolean_AddFunction(void* p, void* v)
{
    if (p && v) static_cast<vtkImplicitBoolean*>(static_cast<vtkImplicitFunction*>(p))->AddFunction(static_cast<vtkImplicitFunction*>(v));
}

extern "C" __declspec(dllexport) void vtkImplicitBoolean_RemoveFunction(void* p, void* v)
{
    if (p && v) static_cast<vtkImplicitBoolean*>(static_cast<vtkImplicitFunction*>(p))->RemoveFunction(static_cast<vtkImplicitFunction*>(v));
}

extern "C" __declspec(dllexport) void vtkImplicitBoolean_SetOperationType(void* p, int v)
{
    if (p) static_cast<vtkImplicitBoolean*>(static_cast<vtkImplicitFunction*>(p))->SetOperationType(v);
}

extern "C" __declspec(dllexport) void vtkImplicitBoolean_GetOperationType(void* p, int* v)
{
    if (p && v) *v = static_cast<vtkImplicitBoolean*>(static_cast<vtkImplicitFunction*>(p))->GetOperationType();
}
