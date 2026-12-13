#include <vtkProperty.h>
#include <vtkTextProperty.h>
#include <vtkCubeAxesActor.h>
#include <vtkStringArray.h>

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetAxisLabels(void* p, int axis, void* labels) {
    if (p && axis >= 0 && axis < 3) {
        static_cast<vtkCubeAxesActor*>(p)->SetAxisLabels(axis, static_cast<vtkStringArray*>(labels));
    }
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetAxisLabels(void* p, int axis) {
    if (!p || axis < 0 || axis >= 3) return nullptr;
    auto* labels = static_cast<vtkCubeAxesActor*>(p)->GetAxisLabels(axis);
    // Transfer one retained reference to the Fortran output wrapper.
    if (labels) labels->Register(nullptr);
    return labels;
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_New() { return vtkCubeAxesActor::New(); }
#include <vtkCamera.h>
#include <algorithm>
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetCamera(void* p,void* c) {
    if(p) static_cast<vtkCubeAxesActor*>(p)->SetCamera(static_cast<vtkCamera*>(c));
}
extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetCamera(void* p) {
    auto* c = p ? static_cast<vtkCubeAxesActor*>(p)->GetCamera() : nullptr;
    if(c) c->Register(nullptr);
    return c;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetBounds(void* p,const double* b) {
    if(p && b) static_cast<vtkCubeAxesActor*>(p)->SetBounds(b[0],b[1],b[2],b[3],b[4],b[5]);
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_GetBounds(void* p,double* b) {
    if(p && b) std::copy_n(static_cast<vtkCubeAxesActor*>(p)->GetBounds(),6,b);
}

#include <cstring>
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxisRange(void* p,const double* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetXAxisRange(v[0],v[1]);
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_GetXAxisRange(void* p,double* v) {
    if(p && v) std::copy_n(static_cast<vtkCubeAxesActor*>(p)->GetXAxisRange(),2,v);
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXTitle(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetXTitle(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetXTitle(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetXTitle() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXUnits(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetXUnits(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetXUnits(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetXUnits() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXLabelFormat(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetXLabelFormat(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetXLabelFormat(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetXLabelFormat() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxisRange(void* p,const double* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetYAxisRange(v[0],v[1]);
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_GetYAxisRange(void* p,double* v) {
    if(p && v) std::copy_n(static_cast<vtkCubeAxesActor*>(p)->GetYAxisRange(),2,v);
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYTitle(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetYTitle(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetYTitle(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetYTitle() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYUnits(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetYUnits(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetYUnits(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetYUnits() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYLabelFormat(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetYLabelFormat(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetYLabelFormat(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetYLabelFormat() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxisRange(void* p,const double* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetZAxisRange(v[0],v[1]);
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_GetZAxisRange(void* p,double* v) {
    if(p && v) std::copy_n(static_cast<vtkCubeAxesActor*>(p)->GetZAxisRange(),2,v);
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZTitle(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetZTitle(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetZTitle(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetZTitle() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZUnits(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetZUnits(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetZUnits(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetZUnits() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZLabelFormat(void* p,const char* v) {
    if(p && v) static_cast<vtkCubeAxesActor*>(p)->SetZLabelFormat(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetZLabelFormat(void* p,char* v,int capacity) {
    const char* s = p ? static_cast<vtkCubeAxesActor*>(p)->GetZLabelFormat() : nullptr;
    int n = s ? static_cast<int>(std::strlen(s)) : 0;
    if(v && capacity > 0) {
        int count = std::min(n,capacity-1);
        if(count) std::memcpy(v,s,count);
        v[count] = '\0';
    }
    return n;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxisVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetXAxisVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetXAxisVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetXAxisVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxisLabelVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetXAxisLabelVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetXAxisLabelVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetXAxisLabelVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxisTickVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetXAxisTickVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetXAxisTickVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetXAxisTickVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxisMinorTickVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetXAxisMinorTickVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetXAxisMinorTickVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetXAxisMinorTickVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawXGridlines(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawXGridlines(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawXGridlines(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawXGridlines() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawXInnerGridlines(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawXInnerGridlines(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawXInnerGridlines(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawXInnerGridlines() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawXGridpolys(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawXGridpolys(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawXGridpolys(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawXGridpolys() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxisVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetYAxisVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetYAxisVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetYAxisVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxisLabelVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetYAxisLabelVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetYAxisLabelVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetYAxisLabelVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxisTickVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetYAxisTickVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetYAxisTickVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetYAxisTickVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxisMinorTickVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetYAxisMinorTickVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetYAxisMinorTickVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetYAxisMinorTickVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawYGridlines(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawYGridlines(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawYGridlines(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawYGridlines() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawYInnerGridlines(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawYInnerGridlines(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawYInnerGridlines(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawYInnerGridlines() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawYGridpolys(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawYGridpolys(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawYGridpolys(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawYGridpolys() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxisVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetZAxisVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetZAxisVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetZAxisVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxisLabelVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetZAxisLabelVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetZAxisLabelVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetZAxisLabelVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxisTickVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetZAxisTickVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetZAxisTickVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetZAxisTickVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxisMinorTickVisibility(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetZAxisMinorTickVisibility(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetZAxisMinorTickVisibility(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetZAxisMinorTickVisibility() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawZGridlines(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawZGridlines(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawZGridlines(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawZGridlines() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawZInnerGridlines(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawZInnerGridlines(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawZInnerGridlines(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawZInnerGridlines() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetDrawZGridpolys(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetDrawZGridpolys(v != 0);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetDrawZGridpolys(void* p) {
    return p && static_cast<vtkCubeAxesActor*>(p)->GetDrawZGridpolys() ? 1 : 0;
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetFlyMode(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetFlyMode(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetFlyMode(void* p) {
    return p ? static_cast<vtkCubeAxesActor*>(p)->GetFlyMode() : 0;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetTickLocation(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetTickLocation(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetTickLocation(void* p) {
    return p ? static_cast<vtkCubeAxesActor*>(p)->GetTickLocation() : 0;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetGridLineLocation(void* p,int v) {
    if (p) static_cast<vtkCubeAxesActor*>(p)->SetGridLineLocation(v);
}
extern "C" __declspec(dllexport) int vtkCubeAxesActor_GetGridLineLocation(void* p) {
    return p ? static_cast<vtkCubeAxesActor*>(p)->GetGridLineLocation() : 0;
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetTitleTextProperty(void* p,int axis) {
    if(!p || axis < 0 || axis > 2) return nullptr;
    auto* q = static_cast<vtkCubeAxesActor*>(p)->GetTitleTextProperty(axis);
    if(q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetLabelTextProperty(void* p,int axis) {
    if(!p || axis < 0 || axis > 2) return nullptr;
    auto* q = static_cast<vtkCubeAxesActor*>(p)->GetLabelTextProperty(axis);
    if(q) q->Register(nullptr);
    return q;
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetXAxesLinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetXAxesLinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxesLinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetXAxesLinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetXAxesGridlinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetXAxesGridlinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxesGridlinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetXAxesGridlinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetXAxesInnerGridlinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetXAxesInnerGridlinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxesInnerGridlinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetXAxesInnerGridlinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetXAxesGridpolysProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetXAxesGridpolysProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetXAxesGridpolysProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetXAxesGridpolysProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetYAxesLinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetYAxesLinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxesLinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetYAxesLinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetYAxesGridlinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetYAxesGridlinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxesGridlinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetYAxesGridlinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetYAxesInnerGridlinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetYAxesInnerGridlinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxesInnerGridlinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetYAxesInnerGridlinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetYAxesGridpolysProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetYAxesGridpolysProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetYAxesGridpolysProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetYAxesGridpolysProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetZAxesLinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetZAxesLinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxesLinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetZAxesLinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetZAxesGridlinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetZAxesGridlinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxesGridlinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetZAxesGridlinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetZAxesInnerGridlinesProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetZAxesInnerGridlinesProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxesInnerGridlinesProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetZAxesInnerGridlinesProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void* vtkCubeAxesActor_GetZAxesGridpolysProperty(void* p) {
    auto* q = p ? static_cast<vtkCubeAxesActor*>(p)->GetZAxesGridpolysProperty() : nullptr;
    if (q) q->Register(nullptr);
    return q;
}
extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetZAxesGridpolysProperty(void* p, void* q) {
    if (p && q) static_cast<vtkCubeAxesActor*>(p)->SetZAxesGridpolysProperty(static_cast<vtkProperty*>(q));
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetScreenSize(void* p,double v) {
    if(p) static_cast<vtkCubeAxesActor*>(p)->SetScreenSize(v);
}

extern "C" __declspec(dllexport) void vtkCubeAxesActor_SetLabelOffset(void* p,double v) {
    if(p) static_cast<vtkCubeAxesActor*>(p)->SetLabelOffset(v);
}
extern "C" __declspec(dllexport) double vtkCubeAxesActor_GetLabelOffset(void* p) {
    return p ? static_cast<vtkCubeAxesActor*>(p)->GetLabelOffset() : 0.0;
}
