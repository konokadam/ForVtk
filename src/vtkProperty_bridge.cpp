// Stage 82: native vtkProperty API additions for the Fortran OOP binding.
#include <vtkProperty.h>

#if defined(_WIN32)
#define FORVTK_API __declspec(dllexport)
#else
#define FORVTK_API
#endif

extern "C" {

FORVTK_API void vtkProperty_SetOpacity(void* handle, double opacity) {
    if (handle) {
        static_cast<vtkProperty*>(handle)->SetOpacity(opacity);
    }
}

FORVTK_API double vtkProperty_GetOpacity(void* handle) {
    return handle ? static_cast<vtkProperty*>(handle)->GetOpacity() : 0.0;
}

FORVTK_API void vtkProperty_SetColor(void* handle, const double* rgb) {
    if (handle && rgb) {
        static_cast<vtkProperty*>(handle)->SetColor(rgb[0], rgb[1], rgb[2]);
    }
}

FORVTK_API void vtkProperty_GetColor(void* handle, double* rgb) {
    if (!rgb) {
        return;
    }

    rgb[0] = 0.0;
    rgb[1] = 0.0;
    rgb[2] = 0.0;

    if (handle) {
        static_cast<vtkProperty*>(handle)->GetColor(rgb);
    }
}

} // extern "C"




// Existing property ABI operations.
#include <vtkProperty.h>
extern "C" {
__declspec(dllexport) void* fv_property_new() { return vtkProperty::New(); }
__declspec(dllexport) void fv_property_set_rep(void* p, int mode) {
    if (p) static_cast<vtkProperty*>(p)->SetRepresentation(mode);
}
__declspec(dllexport) int fv_property_get_rep(void* p) {
    return p ? static_cast<vtkProperty*>(p)->GetRepresentation() : -1;
}
__declspec(dllexport) void fv_property_set_edges(void* p, int enabled) {
    if (p) static_cast<vtkProperty*>(p)->SetEdgeVisibility(enabled);
}
__declspec(dllexport) int fv_property_get_edges(void* p) {
    return p ? static_cast<vtkProperty*>(p)->GetEdgeVisibility() : -1;
}
__declspec(dllexport) void fv_property_set_edge_color(void* p, const double* rgb) {
    if (p && rgb) static_cast<vtkProperty*>(p)->SetEdgeColor(rgb);
}
__declspec(dllexport) void fv_property_get_edge_color(void* p, double* rgb) {
    if (p && rgb) static_cast<vtkProperty*>(p)->GetEdgeColor(rgb);
}
}

extern "C" __declspec(dllexport) void vtkProperty_SetLineWidth(void* p, double v) {
    if (p) static_cast<vtkProperty*>(p)->SetLineWidth(static_cast<float>(v));
}
extern "C" __declspec(dllexport) double vtkProperty_GetLineWidth(void* p) {
    return p ? static_cast<vtkProperty*>(p)->GetLineWidth() : 0.0;
}

extern "C" __declspec(dllexport) void vtkProperty_SetPointSize(void* p, double v) {
    if (p) static_cast<vtkProperty*>(p)->SetPointSize(static_cast<float>(v));
}
extern "C" __declspec(dllexport) double vtkProperty_GetPointSize(void* p) {
    return p ? static_cast<vtkProperty*>(p)->GetPointSize() : 0.0;
}

extern "C" __declspec(dllexport) void vtkProperty_SetAmbient(void* p,double v) {
    if(p) static_cast<vtkProperty*>(p)->SetAmbient(v);
}
extern "C" __declspec(dllexport) double vtkProperty_GetAmbient(void* p) {
    return p ? static_cast<vtkProperty*>(p)->GetAmbient() : 0.0;
}

extern "C" __declspec(dllexport) void vtkProperty_SetDiffuse(void* p,double v) {
    if(p) static_cast<vtkProperty*>(p)->SetDiffuse(v);
}
extern "C" __declspec(dllexport) double vtkProperty_GetDiffuse(void* p) {
    return p ? static_cast<vtkProperty*>(p)->GetDiffuse() : 0.0;
}

extern "C" __declspec(dllexport) void vtkProperty_SetSpecular(void* p,double v) {
    if(p) static_cast<vtkProperty*>(p)->SetSpecular(v);
}
extern "C" __declspec(dllexport) double vtkProperty_GetSpecular(void* p) {
    return p ? static_cast<vtkProperty*>(p)->GetSpecular() : 0.0;
}

extern "C" __declspec(dllexport) void vtkProperty_SetSpecularPower(void* p,double v) {
    if(p) static_cast<vtkProperty*>(p)->SetSpecularPower(v);
}
extern "C" __declspec(dllexport) double vtkProperty_GetSpecularPower(void* p) {
    return p ? static_cast<vtkProperty*>(p)->GetSpecularPower() : 0.0;
}

extern "C" __declspec(dllexport) void vtkProperty_SetLighting(void* p, int enabled) {
    if (p) static_cast<vtkProperty*>(p)->SetLighting(enabled != 0);
}

extern "C" __declspec(dllexport) int vtkProperty_GetLighting(void* p) {
    return p && static_cast<vtkProperty*>(p)->GetLighting() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkProperty_LightingOn(void* p) {
    if (p) static_cast<vtkProperty*>(p)->LightingOn();
}

extern "C" __declspec(dllexport) void vtkProperty_LightingOff(void* p) {
    if (p) static_cast<vtkProperty*>(p)->LightingOff();
}
