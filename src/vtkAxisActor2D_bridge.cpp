#include <vtkAxisActor2D.h>

#include <algorithm>
#include <cstring>
#include <string>
#include <vtkTextProperty.h>

extern "C" __declspec(dllexport) void* vtkAxisActor2D_New() { return vtkAxisActor2D::New(); }

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetPoint1(void* p, double* v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetPoint1(v);
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_GetPoint1(void* p, double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxisActor2D*>(p)->GetPoint1(), 2, v);
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetPoint2(void* p, double* v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetPoint2(v);
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_GetPoint2(void* p, double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxisActor2D*>(p)->GetPoint2(), 2, v);
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetRange(void* p, double* v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetRange(v);
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_GetRange(void* p, double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxisActor2D*>(p)->GetRange(), 2, v);
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetRulerDistance(void* p, double v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetRulerDistance(v);
}

extern "C" __declspec(dllexport) double vtkAxisActor2D_GetRulerDistance(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetRulerDistance() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetNumberOfLabels(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetNumberOfLabels(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetNumberOfLabels(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetNumberOfLabels() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetNumberOfMinorTicks(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetNumberOfMinorTicks(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetNumberOfMinorTicks(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetNumberOfMinorTicks() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetTickLength(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetTickLength(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetTickLength(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetTickLength() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetMinorTickLength(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetMinorTickLength(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetMinorTickLength(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetMinorTickLength() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetTickOffset(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetTickOffset(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetTickOffset(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetTickOffset() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetPrecision(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetPrecision(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetPrecision(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetPrecision() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetNotation(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetNotation(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetNotation(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetNotation() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetRulerMode(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetRulerMode(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetRulerMode(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetRulerMode() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetAdjustLabels(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetAdjustLabels(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetAdjustLabels(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetAdjustLabels() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetSnapLabelsToGrid(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetSnapLabelsToGrid(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetSnapLabelsToGrid(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetSnapLabelsToGrid() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetSkipFirstTick(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetSkipFirstTick(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetSkipFirstTick(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetSkipFirstTick() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetAxisVisibility(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetAxisVisibility(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetAxisVisibility(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetAxisVisibility() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetTickVisibility(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetTickVisibility(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetTickVisibility(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetTickVisibility() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetLabelVisibility(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetLabelVisibility(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetLabelVisibility(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetLabelVisibility() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetTitleVisibility(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetTitleVisibility(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetTitleVisibility(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetTitleVisibility() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetTitle(void* p,const char* v) {
    if (p && v) static_cast<vtkAxisActor2D*>(p)->SetTitle(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetTitle(void* p,char* v,int cap) {
    if (!p) return 0;
    auto* a = static_cast<vtkAxisActor2D*>(p);
    const char* raw = a->GetTitle();
    const std::string s = raw ? raw : "";
    const int n = static_cast<int>(s.size());
    if (v && cap > 0) {
        const int k = std::min(n,cap-1);
        std::memcpy(v,s.data(),k);
        v[k] = 0;
    }
    return n;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetLabelFormat(void* p,const char* v) {
    if (p && v) static_cast<vtkAxisActor2D*>(p)->SetLabelFormat(v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetLabelFormat(void* p,char* v,int cap) {
    if (!p) return 0;
    auto* a = static_cast<vtkAxisActor2D*>(p);
    const std::string s = (a->GetLabelFormat() ? a->GetLabelFormat() : "");
    const int n = static_cast<int>(s.size());
    if (v && cap > 0) {
        const int k = std::min(n,cap-1);
        std::memcpy(v,s.data(),k);
        v[k] = 0;
    }
    return n;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetTitleTextProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor2D*>(p)->SetTitleTextProperty(static_cast<vtkTextProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkAxisActor2D_GetTitleTextProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor2D*>(p)->GetTitleTextProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetLabelTextProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor2D*>(p)->SetLabelTextProperty(static_cast<vtkTextProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkAxisActor2D_GetLabelTextProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor2D*>(p)->GetLabelTextProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetTitlePosition(void* p, double v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetTitlePosition(v);
}

extern "C" __declspec(dllexport) double vtkAxisActor2D_GetTitlePosition(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetTitlePosition() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetFontFactor(void* p, double v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetFontFactor(v);
}

extern "C" __declspec(dllexport) double vtkAxisActor2D_GetFontFactor(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetFontFactor() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetLabelFactor(void* p, double v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetLabelFactor(v);
}

extern "C" __declspec(dllexport) double vtkAxisActor2D_GetLabelFactor(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetLabelFactor() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetSizeFontRelativeToAxis(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetSizeFontRelativeToAxis(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetSizeFontRelativeToAxis(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetSizeFontRelativeToAxis() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_SetUseFontSizeFromProperty(void* p, int v) {
    if (p) static_cast<vtkAxisActor2D*>(p)->SetUseFontSizeFromProperty(v != 0);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetUseFontSizeFromProperty(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetUseFontSizeFromProperty() : 0;
}

extern "C" __declspec(dllexport) void vtkAxisActor2D_GetAdjustedRange(void* p, double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxisActor2D*>(p)->GetAdjustedRange(), 2, v);
}

extern "C" __declspec(dllexport) int vtkAxisActor2D_GetAdjustedNumberOfLabels(void* p) {
    return p ? static_cast<vtkAxisActor2D*>(p)->GetAdjustedNumberOfLabels() : 0;
}
