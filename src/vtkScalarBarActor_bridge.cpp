// Native vtkScalarBarActor ABI.
#include <vtkScalarBarActor.h>
#include <vtkLookupTable.h>
#include <vtkDoubleArray.h>
#define API __declspec(dllexport)

extern "C" {
API void* fv_c2_bar_new(){return vtkScalarBarActor::New();}
}

extern "C" {
API void fv_c2_bar_lut(void* b,void* l){if(b) static_cast<vtkScalarBarActor*>(b)->SetLookupTable(static_cast<vtkLookupTable*>(l));}
}

extern "C" {
API void fv_c2_bar_title(void* b,const char* s){if(b&&s) static_cast<vtkScalarBarActor*>(b)->SetTitle(s);}
}

extern "C" {
API void fv_c2_bar_labels(void* b,int n){if(b) static_cast<vtkScalarBarActor*>(b)->SetNumberOfLabels(n);}
}


extern "C" {

API void vtkScalarBarActor_SetCustomLabels(void* handle, void* labels) {
    auto* bar = static_cast<vtkScalarBarActor*>(handle);
    if (bar) bar->SetCustomLabels(static_cast<vtkDoubleArray*>(labels));
}

API void* vtkScalarBarActor_GetCustomLabels(void* handle) {
    auto* bar = static_cast<vtkScalarBarActor*>(handle);
    auto* labels = bar ? bar->GetCustomLabels() : nullptr;
    // Transfer one retained reference to AdoptInternalHandle.
    if (labels) labels->Register(nullptr);
    return labels;
}

API void vtkScalarBarActor_SetUseCustomLabels(void* handle, int enabled) {
    auto* bar = static_cast<vtkScalarBarActor*>(handle);
    if (bar) bar->SetUseCustomLabels(enabled != 0);
}

API int vtkScalarBarActor_GetUseCustomLabels(void* handle) {
    auto* bar = static_cast<vtkScalarBarActor*>(handle);
    return bar ? bar->GetUseCustomLabels() : 0;
}

API void vtkScalarBarActor_UseCustomLabelsOn(void* handle) {
    auto* bar = static_cast<vtkScalarBarActor*>(handle);
    if (bar) bar->UseCustomLabelsOn();
}

API void vtkScalarBarActor_UseCustomLabelsOff(void* handle) {
    auto* bar = static_cast<vtkScalarBarActor*>(handle);
    if (bar) bar->UseCustomLabelsOff();
}

API void vtkScalarBarActor_SetMaximumNumberOfColors(void* handle, int count) {
    auto* bar = static_cast<vtkScalarBarActor*>(handle);
    if (bar) bar->SetMaximumNumberOfColors(count);
}

API int vtkScalarBarActor_GetMaximumNumberOfColors(void* handle) {
    auto* bar = static_cast<vtkScalarBarActor*>(handle);
    return bar ? bar->GetMaximumNumberOfColors() : 0;
}
}
