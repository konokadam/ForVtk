#include <vtkProperty.h>
#include <vtkTextProperty.h>
#include <string>
#include <cstring>
#include <algorithm>
#include <vtkPolarAxesActor.h>
#include <cstdint>
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_New() { return vtkPolarAxesActor::New(); }
#include <vtkCamera.h>
extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetCamera(void* p,void* c) {
    if(p) static_cast<vtkPolarAxesActor*>(p)->SetCamera(static_cast<vtkCamera*>(c));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetCamera(void* p) {
    auto* c = p ? static_cast<vtkPolarAxesActor*>(p)->GetCamera() : nullptr;
    if(c) c->Register(nullptr);
    return c;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPole(void* p, const double* v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPole(v[0], v[1], v[2]);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPole(void* p, double* v) {
    if (!p || !v) return;
    const auto* q = static_cast<vtkPolarAxesActor*>(p)->GetPole();
    for (int i = 0; i < 3; ++i) v[i] = q[i];
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRange(void* p, const double* v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRange(v[0], v[1]);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRange(void* p, double* v) {
    if (!p || !v) return;
    const auto* q = static_cast<vtkPolarAxesActor*>(p)->GetRange();
    for (int i = 0; i < 2; ++i) v[i] = q[i];
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetMinimumRadius(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetMinimumRadius(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetMinimumRadius(void* p, double* v) {
    if (!p || !v) return;
    *v = static_cast<vtkPolarAxesActor*>(p)->GetMinimumRadius();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetMaximumRadius(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetMaximumRadius(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetMaximumRadius(void* p, double* v) {
    if (!p || !v) return;
    *v = static_cast<vtkPolarAxesActor*>(p)->GetMaximumRadius();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetMinimumAngle(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetMinimumAngle(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetMinimumAngle(void* p, double* v) {
    if (!p || !v) return;
    *v = static_cast<vtkPolarAxesActor*>(p)->GetMinimumAngle();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetMaximumAngle(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetMaximumAngle(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetMaximumAngle(void* p, double* v) {
    if (!p || !v) return;
    *v = static_cast<vtkPolarAxesActor*>(p)->GetMaximumAngle();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRequestedNumberOfRadialAxes(void* p, std::int64_t v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRequestedNumberOfRadialAxes(static_cast<vtkIdType>(v));
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRequestedNumberOfRadialAxes(void* p, std::int64_t* v) {
    if (p && v) *v = static_cast<std::int64_t>(static_cast<vtkPolarAxesActor*>(p)->GetRequestedNumberOfRadialAxes());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRequestedNumberOfPolarAxes(void* p, std::int64_t v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRequestedNumberOfPolarAxes(static_cast<vtkIdType>(v));
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRequestedNumberOfPolarAxes(void* p, std::int64_t* v) {
    if (p && v) *v = static_cast<std::int64_t>(static_cast<vtkPolarAxesActor*>(p)->GetRequestedNumberOfPolarAxes());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetDeltaRangeMajor(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetDeltaRangeMajor(v);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetDeltaRangeMajor(void* p, double* v) {
    if (p && v) *v = static_cast<double>(static_cast<vtkPolarAxesActor*>(p)->GetDeltaRangeMajor());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetDeltaRangeMinor(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetDeltaRangeMinor(v);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetDeltaRangeMinor(void* p, double* v) {
    if (p && v) *v = static_cast<double>(static_cast<vtkPolarAxesActor*>(p)->GetDeltaRangeMinor());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRequestedDeltaRangePolarAxes(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRequestedDeltaRangePolarAxes(v);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRequestedDeltaRangePolarAxes(void* p, double* v) {
    if (p && v) *v = static_cast<double>(static_cast<vtkPolarAxesActor*>(p)->GetRequestedDeltaRangePolarAxes());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetDeltaAngleMajor(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetDeltaAngleMajor(v);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetDeltaAngleMajor(void* p, double* v) {
    if (p && v) *v = static_cast<double>(static_cast<vtkPolarAxesActor*>(p)->GetDeltaAngleMajor());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetDeltaAngleMinor(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetDeltaAngleMinor(v);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetDeltaAngleMinor(void* p, double* v) {
    if (p && v) *v = static_cast<double>(static_cast<vtkPolarAxesActor*>(p)->GetDeltaAngleMinor());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRequestedDeltaAngleRadialAxes(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRequestedDeltaAngleRadialAxes(v);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRequestedDeltaAngleRadialAxes(void* p, double* v) {
    if (p && v) *v = static_cast<double>(static_cast<vtkPolarAxesActor*>(p)->GetRequestedDeltaAngleRadialAxes());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetDrawRadialGridlines(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetDrawRadialGridlines(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetDrawRadialGridlines(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetDrawRadialGridlines());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetDrawPolarArcsGridlines(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetDrawPolarArcsGridlines(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetDrawPolarArcsGridlines(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetDrawPolarArcsGridlines());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetAxisTickMatchesPolarAxes(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetAxisTickMatchesPolarAxes(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetAxisTickMatchesPolarAxes(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetAxisTickMatchesPolarAxes());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetArcTickMatchesRadialAxes(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetArcTickMatchesRadialAxes(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetArcTickMatchesRadialAxes(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetArcTickMatchesRadialAxes());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetLog(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetLog(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetLog(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetLog());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarAxisVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetPolarAxisVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarTitleVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarTitleVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarTitleVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetPolarTitleVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarLabelVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarLabelVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarLabelVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetPolarLabelVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarTickVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarTickVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarTickVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetPolarTickVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetAxisTickVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetAxisTickVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetAxisTickVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetAxisTickVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetAxisMinorTickVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetAxisMinorTickVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetAxisMinorTickVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetAxisMinorTickVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetArcTickVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetArcTickVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetArcTickVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetArcTickVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetArcMinorTickVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetArcMinorTickVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetArcMinorTickVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetArcMinorTickVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRadialAxesVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRadialAxesVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRadialAxesVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetRadialAxesVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRadialTitleVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRadialTitleVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRadialTitleVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetRadialTitleVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarArcsVisibility(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarArcsVisibility(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarArcsVisibility(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetPolarArcsVisibility());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetArcTicksOriginToPolarAxis(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetArcTicksOriginToPolarAxis(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetArcTicksOriginToPolarAxis(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetArcTicksOriginToPolarAxis());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRadialAxesOriginToPolarAxis(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRadialAxesOriginToPolarAxis(v != 0);
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRadialAxesOriginToPolarAxis(void* p, int* v) {
    if (p && v) *v = static_cast<int>(static_cast<vtkPolarAxesActor*>(p)->GetRadialAxesOriginToPolarAxis());
}


extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetScreenSize(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetScreenSize(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetScreenSize(void* p, double* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetScreenSize();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarLabelOffset(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarLabelOffset(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarLabelOffset(void* p, double* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetPolarLabelOffset();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarExponentOffset(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarExponentOffset(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarExponentOffset(void* p, double* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetPolarExponentOffset();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarTitleOffset(void* p, const double* v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarTitleOffset(v[0], v[1]);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarTitleOffset(void* p, double* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    const auto* q = a->GetPolarTitleOffset(); v[0] = q[0]; v[1] = q[1];
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRadialTitleOffset(void* p, const double* v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRadialTitleOffset(v[0], v[1]);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRadialTitleOffset(void* p, double* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    const auto* q = a->GetRadialTitleOffset(); v[0] = q[0]; v[1] = q[1];
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRadialUnits(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRadialUnits(v != 0);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRadialUnits(void* p, int* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetRadialUnits();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisTitleLocation(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisTitleLocation(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarAxisTitleLocation(void* p, int* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetPolarAxisTitleLocation();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRadialAxisTitleLocation(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRadialAxisTitleLocation(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRadialAxisTitleLocation(void* p, int* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetRadialAxisTitleLocation();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetExponentLocation(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetExponentLocation(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetExponentLocation(void* p, int* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetExponentLocation();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetTickLocation(void* p, int v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetTickLocation(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetTickLocation(void* p, int* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetTickLocation();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetSmallestVisiblePolarAngle(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetSmallestVisiblePolarAngle(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetSmallestVisiblePolarAngle(void* p, double* v) {
    if (!p || !v) return;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    *v = a->GetSmallestVisiblePolarAngle();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisTitle(void* p, const char* v) {
    if (p && v) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisTitle(v);
}
extern "C" __declspec(dllexport) int vtkPolarAxesActor_GetPolarAxisTitle(void* p, char* v, int n) {
    if (!p) return 0;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    const std::string text = a->GetPolarAxisTitle();
    if (v && n > 0) {
        const auto count = std::min(text.size(), static_cast<size_t>(n-1));
        std::memcpy(v, text.data(), count);
        v[count] = '\0';
    }
    return static_cast<int>(text.size());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarLabelFormat(void* p, const char* v) {
    if (p && v) static_cast<vtkPolarAxesActor*>(p)->SetPolarLabelFormat(v);
}
extern "C" __declspec(dllexport) int vtkPolarAxesActor_GetPolarLabelFormat(void* p, char* v, int n) {
    if (!p) return 0;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    const std::string text = a->GetPolarLabelFormat() ? a->GetPolarLabelFormat() : "";
    if (v && n > 0) {
        const auto count = std::min(text.size(), static_cast<size_t>(n-1));
        std::memcpy(v, text.data(), count);
        v[count] = '\0';
    }
    return static_cast<int>(text.size());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRadialAngleFormat(void* p, const char* v) {
    if (p && v) static_cast<vtkPolarAxesActor*>(p)->SetRadialAngleFormat(v);
}
extern "C" __declspec(dllexport) int vtkPolarAxesActor_GetRadialAngleFormat(void* p, char* v, int n) {
    if (!p) return 0;
    auto* a = static_cast<vtkPolarAxesActor*>(p);
    const std::string text = a->GetRadialAngleFormat() ? a->GetRadialAngleFormat() : "";
    if (v && n > 0) {
        const auto count = std::min(text.size(), static_cast<size_t>(n-1));
        std::memcpy(v, text.data(), count);
        v[count] = '\0';
    }
    return static_cast<int>(text.size());
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetPolarAxisProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetPolarAxisProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetLastRadialAxisProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetLastRadialAxisProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetLastRadialAxisProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetLastRadialAxisProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetSecondaryRadialAxesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetSecondaryRadialAxesProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetSecondaryRadialAxesProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetSecondaryRadialAxesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarArcsProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetPolarArcsProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetPolarArcsProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetPolarArcsProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetSecondaryPolarArcsProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetSecondaryPolarArcsProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetSecondaryPolarArcsProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetSecondaryPolarArcsProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisTitleTextProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisTitleTextProperty(static_cast<vtkTextProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetPolarAxisTitleTextProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetPolarAxisTitleTextProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisLabelTextProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisLabelTextProperty(static_cast<vtkTextProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetPolarAxisLabelTextProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetPolarAxisLabelTextProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetLastRadialAxisTextProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetLastRadialAxisTextProperty(static_cast<vtkTextProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetLastRadialAxisTextProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetLastRadialAxisTextProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetSecondaryRadialAxesTextProperty(void* p, void* q) {
    if (p && q) static_cast<vtkPolarAxesActor*>(p)->SetSecondaryRadialAxesTextProperty(static_cast<vtkTextProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkPolarAxesActor_GetSecondaryRadialAxesTextProperty(void* p) {
    auto* q = p ? static_cast<vtkPolarAxesActor*>(p)->GetSecondaryRadialAxesTextProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetArcMajorTickSize(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetArcMajorTickSize(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetArcMajorTickSize(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetArcMajorTickSize();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisMajorTickSize(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisMajorTickSize(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarAxisMajorTickSize(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetPolarAxisMajorTickSize();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetLastRadialAxisMajorTickSize(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetLastRadialAxisMajorTickSize(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetLastRadialAxisMajorTickSize(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetLastRadialAxisMajorTickSize();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisTickRatioSize(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisTickRatioSize(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarAxisTickRatioSize(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetPolarAxisTickRatioSize();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetLastAxisTickRatioSize(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetLastAxisTickRatioSize(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetLastAxisTickRatioSize(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetLastAxisTickRatioSize();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetArcTickRatioSize(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetArcTickRatioSize(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetArcTickRatioSize(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetArcTickRatioSize();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetTickRatioRadiusSize(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetTickRatioRadiusSize(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetTickRatioRadiusSize(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetTickRatioRadiusSize();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisMajorTickThickness(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisMajorTickThickness(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarAxisMajorTickThickness(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetPolarAxisMajorTickThickness();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetLastRadialAxisMajorTickThickness(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetLastRadialAxisMajorTickThickness(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetLastRadialAxisMajorTickThickness(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetLastRadialAxisMajorTickThickness();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetArcMajorTickThickness(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetArcMajorTickThickness(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetArcMajorTickThickness(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetArcMajorTickThickness();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetPolarAxisTickRatioThickness(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetPolarAxisTickRatioThickness(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetPolarAxisTickRatioThickness(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetPolarAxisTickRatioThickness();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetLastAxisTickRatioThickness(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetLastAxisTickRatioThickness(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetLastAxisTickRatioThickness(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetLastAxisTickRatioThickness();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetArcTickRatioThickness(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetArcTickRatioThickness(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetArcTickRatioThickness(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetArcTickRatioThickness();
}

extern "C" __declspec(dllexport) void vtkPolarAxesActor_SetRatio(void* p, double v) {
    if (p) static_cast<vtkPolarAxesActor*>(p)->SetRatio(v);
}
extern "C" __declspec(dllexport) void vtkPolarAxesActor_GetRatio(void* p, double* v) {
    if (p && v) *v = static_cast<vtkPolarAxesActor*>(p)->GetRatio();
}
