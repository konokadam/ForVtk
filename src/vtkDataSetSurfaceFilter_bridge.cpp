#include <vtkDataSetSurfaceFilter.h>
#include <vtkPolyData.h>
#include <vtkUnstructuredGrid.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkDataSetSurfaceFilter_New() {
    return vtkDataSetSurfaceFilter::New();
}

FV_API void vtkDataSetSurfaceFilter_SetInputData(void* filter, void* data) {
    auto* input = vtkUnstructuredGrid::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkDataSetSurfaceFilter*>(filter)->SetInputData(input);
}

FV_API void vtkDataSetSurfaceFilter_Update(void* filter) {
    if (filter) static_cast<vtkDataSetSurfaceFilter*>(filter)->Update();
}

FV_API void* vtkDataSetSurfaceFilter_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = static_cast<vtkDataSetSurfaceFilter*>(filter)->GetOutput();
    if (output) output->Register(nullptr);
    return output;
}
}
