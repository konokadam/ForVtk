#include <vtkImplicitFunction.h>

extern "C" __declspec(dllexport) double vtkImplicitFunction_FunctionValue(void* p, const double* x)
{
    return p ? static_cast<vtkImplicitFunction*>(p)->FunctionValue(x) : 0.0;
}

extern "C" __declspec(dllexport) void vtkImplicitFunction_FunctionGradient(void* p, const double* x, double* g)
{
    if (p) static_cast<vtkImplicitFunction*>(p)->FunctionGradient(x,g);
}
