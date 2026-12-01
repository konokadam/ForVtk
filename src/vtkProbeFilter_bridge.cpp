// Stage14K20DS: native vtkProbeFilter bridge, exported separately from bridge.cpp.
// GetOutput returns a new reference; the Fortran vtkObjectHandle owns that reference.
#include <vtkProbeFilter.h>
#include <vtkPolyData.h>
#include <vtkUnstructuredGrid.h>

#if defined(_WIN32)
#define FORVTK_PROBE_API __declspec(dllexport)
#else
#define FORVTK_PROBE_API
#endif

extern "C" {
FORVTK_PROBE_API void* vtkProbeFilter_New() {
    return vtkProbeFilter::New();
}

FORVTK_PROBE_API void vtkProbeFilter_SetInputData(void* p, void* data) {
    if (p && data) {
        static_cast<vtkProbeFilter*>(p)->SetInputData(static_cast<vtkPolyData*>(data));
    }
}

FORVTK_PROBE_API void vtkProbeFilter_SetSourceData(void* p, void* data) {
    if (p && data) {
        static_cast<vtkProbeFilter*>(p)->SetSourceData(static_cast<vtkUnstructuredGrid*>(data));
    }
}

FORVTK_PROBE_API void vtkProbeFilter_Update(void* p) {
    if (p) static_cast<vtkProbeFilter*>(p)->Update();
}

FORVTK_PROBE_API void* vtkProbeFilter_GetOutput(void* p) {
    if (!p) return nullptr;
    auto* output = vtkPolyData::SafeDownCast(static_cast<vtkProbeFilter*>(p)->GetOutput());
    if (!output) return nullptr;
    output->Register(nullptr);
    return output;
}
}
