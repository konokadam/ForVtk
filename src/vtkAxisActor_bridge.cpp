#include <vtkProperty.h>
#include <vtkTextProperty.h>
#include <cstring>
#include <string>
#include <vtkAxisActor.h>
extern "C" __declspec(dllexport) void* vtkAxisActor_New() { return vtkAxisActor::New(); }
#include <vtkCamera.h>
#include <algorithm>
extern "C" __declspec(dllexport) void vtkAxisActor_SetCamera(void* p,void* c) {
    if(p) static_cast<vtkAxisActor*>(p)->SetCamera(static_cast<vtkCamera*>(c));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetCamera(void* p) {
    auto* c = p ? static_cast<vtkAxisActor*>(p)->GetCamera() : nullptr;
    if(c) c->Register(nullptr);
    return c;
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetBounds(void* p,const double* b) {
    if(p && b) static_cast<vtkAxisActor*>(p)->SetBounds(b[0],b[1],b[2],b[3],b[4],b[5]);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetBounds(void* p,double* b) {
    if(p && b) std::copy_n(static_cast<vtkAxisActor*>(p)->GetBounds(),6,b);
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetPoint1(void* p,const double* v) {
    if (p && v) static_cast<vtkAxisActor*>(p)->SetPoint1(v[0],v[1],v[2]);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetPoint1(void* p,double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxisActor*>(p)->GetPoint1(),3,v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetPoint2(void* p,const double* v) {
    if (p && v) static_cast<vtkAxisActor*>(p)->SetPoint2(v[0],v[1],v[2]);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetPoint2(void* p,double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxisActor*>(p)->GetPoint2(),3,v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetRange(void* p,const double* v) {
    if (p && v) static_cast<vtkAxisActor*>(p)->SetRange(v[0],v[1]);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetRange(void* p,double* v) {
    if (p && v) std::copy_n(static_cast<vtkAxisActor*>(p)->GetRange(),2,v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetMajorTickSize(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetMajorTickSize(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetMajorTickSize(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetMajorTickSize();
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetMinorTickSize(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetMinorTickSize(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetMinorTickSize(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetMinorTickSize();
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetMajorRangeStart(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetMajorRangeStart(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetMajorRangeStart(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetMajorRangeStart();
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetMinorRangeStart(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetMinorRangeStart(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetMinorRangeStart(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetMinorRangeStart();
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetDeltaRangeMajor(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetDeltaRangeMajor(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetDeltaRangeMajor(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetDeltaRangeMajor();
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetDeltaRangeMinor(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetDeltaRangeMinor(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetDeltaRangeMinor(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetDeltaRangeMinor();
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetMajorStart(void* p,int a,double v) {
    if (p && a>=0 && a<3) static_cast<vtkAxisActor*>(p)->SetMajorStart(a,v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetMajorStart(void* p,int a,double* v) {
    if (p && v && a>=0 && a<3) *v = static_cast<vtkAxisActor*>(p)->GetMajorStart(a);
}
extern "C" __declspec(dllexport) void vtkAxisActor_SetDeltaMajor(void* p,int a,double v) {
    if (p && a>=0 && a<3) static_cast<vtkAxisActor*>(p)->SetDeltaMajor(a,v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetDeltaMajor(void* p,int a,double* v) {
    if (p && v && a>=0 && a<3) *v = static_cast<vtkAxisActor*>(p)->GetDeltaMajor(a);
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetAxisVisibility(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetAxisVisibility(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetAxisVisibility(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetAxisVisibility();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetTickVisibility(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetTickVisibility(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetTickVisibility(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetTickVisibility();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetLabelVisibility(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetLabelVisibility(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetLabelVisibility(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetLabelVisibility();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetTitleVisibility(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetTitleVisibility(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetTitleVisibility(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetTitleVisibility();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetExponentVisibility(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetExponentVisibility(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetExponentVisibility(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetExponentVisibility();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetMinorTicksVisible(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetMinorTicksVisible(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetMinorTicksVisible(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetMinorTicksVisible();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetDrawGridlines(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetDrawGridlines(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetDrawGridlines(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetDrawGridlines();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetDrawInnerGridlines(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetDrawInnerGridlines(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetDrawInnerGridlines(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetDrawInnerGridlines();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetDrawGridpolys(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetDrawGridpolys(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetDrawGridpolys(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetDrawGridpolys();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetDrawGridlinesOnly(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetDrawGridlinesOnly(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetDrawGridlinesOnly(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetDrawGridlinesOnly();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetLog(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetLog(v != 0);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetLog(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetLog();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetAxisType(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetAxisType(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetAxisType(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetAxisType();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetAxisPosition(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetAxisPosition(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetAxisPosition(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetAxisPosition();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetTickLocation(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetTickLocation(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetTickLocation(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetTickLocation();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetDrawGridlinesLocation(void* p,int v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetDrawGridlinesLocation(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetDrawGridlinesLocation(void* p,int* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetDrawGridlinesLocation();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetGridlineXLength(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetGridlineXLength(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetGridlineXLength(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetGridlineXLength();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetGridlineYLength(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetGridlineYLength(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetGridlineYLength(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetGridlineYLength();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetGridlineZLength(void* p,double v) {
    if (p) static_cast<vtkAxisActor*>(p)->SetGridlineZLength(v);
}
extern "C" __declspec(dllexport) void vtkAxisActor_GetGridlineZLength(void* p,double* v) {
    if (p && v) *v = static_cast<vtkAxisActor*>(p)->GetGridlineZLength();
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetTitle(void* p,const char* v) {
    if (p && v) static_cast<vtkAxisActor*>(p)->SetTitle(v);
}
extern "C" __declspec(dllexport) int vtkAxisActor_GetTitle(void* p,char* v,int cap) {
    if (!p) return 0;
    auto* a = static_cast<vtkAxisActor*>(p);
    const std::string s = a->GetTitle();
    const int n = static_cast<int>(s.size());
    if (v && cap > 0) {
        const int k = std::min(n,cap-1);
        std::memcpy(v,s.data(),k);
        v[k] = 0;
    }
    return n;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetLabelFormat(void* p,const char* v) {
    if (p && v) static_cast<vtkAxisActor*>(p)->SetLabelFormat(v);
}
extern "C" __declspec(dllexport) int vtkAxisActor_GetLabelFormat(void* p,char* v,int cap) {
    if (!p) return 0;
    auto* a = static_cast<vtkAxisActor*>(p);
    const std::string s = (a->GetLabelFormat() ? a->GetLabelFormat() : "");
    const int n = static_cast<int>(s.size());
    if (v && cap > 0) {
        const int k = std::min(n,cap-1);
        std::memcpy(v,s.data(),k);
        v[k] = 0;
    }
    return n;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetTitleTextProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetTitleTextProperty(static_cast<vtkTextProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetTitleTextProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetTitleTextProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetLabelTextProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetLabelTextProperty(static_cast<vtkTextProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetLabelTextProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetLabelTextProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetAxisLinesProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetAxisLinesProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetAxisLinesProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetAxisLinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetAxisMainLineProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetAxisMainLineProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetAxisMainLineProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetAxisMainLineProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetAxisMajorTicksProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetAxisMajorTicksProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetAxisMajorTicksProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetAxisMajorTicksProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetAxisMinorTicksProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetAxisMinorTicksProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetAxisMinorTicksProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetAxisMinorTicksProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetGridlinesProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetGridlinesProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetGridlinesProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetGridlinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetInnerGridlinesProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetInnerGridlinesProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetInnerGridlinesProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetInnerGridlinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetGridpolysProperty(void* p,void* q) {
    if (p && q) static_cast<vtkAxisActor*>(p)->SetGridpolysProperty(static_cast<vtkProperty*>(q));
}
extern "C" __declspec(dllexport) void* vtkAxisActor_GetGridpolysProperty(void* p) {
    auto* q = p ? static_cast<vtkAxisActor*>(p)->GetGridpolysProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetTitleScale(void* p,double v) {
    if(p) static_cast<vtkAxisActor*>(p)->SetTitleScale(v);
}

extern "C" __declspec(dllexport) void vtkAxisActor_SetLabelScale(void* p,double v) {
    if(p) static_cast<vtkAxisActor*>(p)->SetLabelScale(v);
}

#include <vtkStringArray.h>
extern "C" __declspec(dllexport) void vtkAxisActor_SetLabels(void* p,void* q) {
    if(p && q) static_cast<vtkAxisActor*>(p)->SetLabels(static_cast<vtkStringArray*>(q));
}
