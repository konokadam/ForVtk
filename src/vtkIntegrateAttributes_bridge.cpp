#include <vtkIntegrateAttributes.h>
#include <vtkDataSet.h>
#include <vtkUnstructuredGrid.h>

#ifdef _WIN32
#define FV_API __declspec(dllexport)
#else
#define FV_API
#endif

extern "C" {
FV_API void* vtkIntegrateAttributes_New() {
    return vtkIntegrateAttributes::New();
}

FV_API void vtkIntegrateAttributes_SetInputData(void* filter, void* data) {
    auto* input = vtkDataSet::SafeDownCast(static_cast<vtkObjectBase*>(data));
    if (filter && input)
        static_cast<vtkIntegrateAttributes*>(filter)->SetInputData(input);
}

FV_API void vtkIntegrateAttributes_Update(void* filter) {
    if (filter) static_cast<vtkIntegrateAttributes*>(filter)->Update();
}

FV_API void* vtkIntegrateAttributes_GetOutput(void* filter) {
    if (!filter) return nullptr;
    auto* output = static_cast<vtkIntegrateAttributes*>(filter)->GetOutput();
    if (output) output->Register(nullptr);
    return output;
}
}
