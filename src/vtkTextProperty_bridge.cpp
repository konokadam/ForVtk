#include <vtkTextProperty.h>
#include <algorithm>
extern "C" __declspec(dllexport) void* vtkTextProperty_New() { return vtkTextProperty::New(); }
extern "C" __declspec(dllexport) void vtkTextProperty_SetColor(void* p,const double* v) {
    if(p && v) static_cast<vtkTextProperty*>(p)->SetColor(v[0],v[1],v[2]);
}
extern "C" __declspec(dllexport) void vtkTextProperty_GetColor(void* p,double* v) {
    if(v) { if(p) std::copy_n(static_cast<vtkTextProperty*>(p)->GetColor(),3,v); else std::fill_n(v,3,0.0); }
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetBackgroundColor(void* p,const double* v) {
    if(p && v) static_cast<vtkTextProperty*>(p)->SetBackgroundColor(v[0],v[1],v[2]);
}
extern "C" __declspec(dllexport) void vtkTextProperty_GetBackgroundColor(void* p,double* v) {
    if(v) { if(p) std::copy_n(static_cast<vtkTextProperty*>(p)->GetBackgroundColor(),3,v); else std::fill_n(v,3,0.0); }
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetOpacity(void* p,double v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetOpacity(v);
}
extern "C" __declspec(dllexport) double vtkTextProperty_GetOpacity(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetOpacity() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetBackgroundOpacity(void* p,double v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetBackgroundOpacity(v);
}
extern "C" __declspec(dllexport) double vtkTextProperty_GetBackgroundOpacity(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetBackgroundOpacity() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetFontSize(void* p,int v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetFontSize(v);
}
extern "C" __declspec(dllexport) int vtkTextProperty_GetFontSize(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetFontSize() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetBold(void* p,int v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetBold(v != 0);
}
extern "C" __declspec(dllexport) int vtkTextProperty_GetBold(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetBold() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetItalic(void* p,int v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetItalic(v != 0);
}
extern "C" __declspec(dllexport) int vtkTextProperty_GetItalic(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetItalic() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetShadow(void* p,int v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetShadow(v != 0);
}
extern "C" __declspec(dllexport) int vtkTextProperty_GetShadow(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetShadow() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetOrientation(void* p,double v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetOrientation(v);
}
extern "C" __declspec(dllexport) double vtkTextProperty_GetOrientation(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetOrientation() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetLineSpacing(void* p,double v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetLineSpacing(v);
}
extern "C" __declspec(dllexport) double vtkTextProperty_GetLineSpacing(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetLineSpacing() : 0;
}

extern "C" __declspec(dllexport) void vtkTextProperty_SetFontFamily(void* p,int v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetFontFamily(v);
}
extern "C" __declspec(dllexport) int vtkTextProperty_GetFontFamily(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetFontFamily() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetFontFamilyToArial(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetFontFamilyToArial();
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetFontFamilyToCourier(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetFontFamilyToCourier();
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetFontFamilyToTimes(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetFontFamilyToTimes();
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetJustification(void* p,int v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetJustification(v);
}
extern "C" __declspec(dllexport) int vtkTextProperty_GetJustification(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetJustification() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetJustificationToLeft(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetJustificationToLeft();
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetJustificationToCentered(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetJustificationToCentered();
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetJustificationToRight(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetJustificationToRight();
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetVerticalJustification(void* p,int v) {
    if(p) static_cast<vtkTextProperty*>(p)->SetVerticalJustification(v);
}
extern "C" __declspec(dllexport) int vtkTextProperty_GetVerticalJustification(void* p) {
    return p ? static_cast<vtkTextProperty*>(p)->GetVerticalJustification() : 0;
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetVerticalJustificationToBottom(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetVerticalJustificationToBottom();
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetVerticalJustificationToCentered(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetVerticalJustificationToCentered();
}
extern "C" __declspec(dllexport) void vtkTextProperty_SetVerticalJustificationToTop(void* p) {
    if(p) static_cast<vtkTextProperty*>(p)->SetVerticalJustificationToTop();
}
