#include <vtkWarpVector.h>
#include <vtkUnstructuredGrid.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkWarpVector_New() {
    return vtkWarpVector::New();
}

FV_API void vtkWarpVector_SetInputData(void* filter, void* data) {
    auto* input = vtkUnstructuredGrid::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkWarpVector*>(filter)->SetInputData(input);
}

FV_API void vtkWarpVector_Update(void* filter) {
    if (filter) static_cast<vtkWarpVector*>(filter)->Update();
}

FV_API void* vtkWarpVector_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = vtkUnstructuredGrid::SafeDownCast(static_cast<vtkWarpVector*>(filter)->GetOutputDataObject(0));
    if (output) output->Register(nullptr);
    return output;
}

FV_API void vtkWarpVector_SetInputArrayToProcess(void* filter, int index, int port, int connection,
                                                 int association, const char* name) {
    if (filter && name)
        static_cast<vtkWarpVector*>(filter)->SetInputArrayToProcess(index, port, connection, association, name);
}

FV_API void vtkWarpVector_SetScaleFactor(void* filter, double scale) {
    if (filter) static_cast<vtkWarpVector*>(filter)->SetScaleFactor(scale);
}
}
