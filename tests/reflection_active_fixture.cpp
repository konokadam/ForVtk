#include <vtkDataSetAttributes.h>

// Test-only fixture: active attribute setters are not yet exposed by ForVtk.
extern "C" __declspec(dllexport) int ref05b_activate(void* p) {
    if (!p) return 0;
    auto* data = static_cast<vtkDataSetAttributes*>(p);
    if (data->SetActiveVectors("a3") < 0) return 0;
    if (data->SetActiveNormals("nm") < 0) return 0;
    if (data->SetActiveTensors("a9") < 0) return 0;
    return 1;
}
