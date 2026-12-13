#include <vtkTriangleFilter.h>
#include <vtkPolyData.h>
#include <vtkUnstructuredGrid.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkTriangleFilter_New() {
    return vtkTriangleFilter::New();
}

FV_API void vtkTriangleFilter_SetInputData(void* filter, void* data) {
    auto* input = vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkTriangleFilter*>(filter)->SetInputData(input);
}

FV_API void vtkTriangleFilter_Update(void* filter) {
    if (filter) static_cast<vtkTriangleFilter*>(filter)->Update();
}

FV_API void* vtkTriangleFilter_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = static_cast<vtkTriangleFilter*>(filter)->GetOutput();
    if (output) output->Register(nullptr);
    return output;
}
}
