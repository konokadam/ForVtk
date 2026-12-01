// Native vtkLookupTable ABI.
#include <vtkLookupTable.h>
#define API __declspec(dllexport)

extern "C" {
API void* fv_c2_lut_new(){return vtkLookupTable::New();}
}

extern "C" {
API void fv_c2_lut_build(void* p){if(p) static_cast<vtkLookupTable*>(p)->Build();}
}

extern "C" {
API void fv_c2_lut_range(void* p,double lo,double hi){if(p) static_cast<vtkLookupTable*>(p)->SetRange(lo,hi);}
}

extern "C" {
API void vtkLookupTable_SetNumberOfTableValues_Legacy(void* p,int n) { if(p && n>0) static_cast<vtkLookupTable*>(p)->SetNumberOfTableValues(n); }
}

extern "C" {
API void vtkLookupTable_SetTableValue_Legacy(void* p,int i,double r,double g,double b,double a) { if(p) static_cast<vtkLookupTable*>(p)->SetTableValue(i,r,g,b,a); }
}

extern "C" {
API void vtkLookupTable_GetTableValue_Legacy(void* p,int i,double* rgba) { if(!rgba)return; for(int j=0;j<4;++j)rgba[j]=-1.; if(p) static_cast<vtkLookupTable*>(p)->GetTableValue(i,rgba); }
}

extern "C" {
API void vtkLookupTable_GetRange_Legacy(void* p,double* range) { if(!range)return; range[0]=range[1]=-1.; if(p) { auto q=static_cast<vtkLookupTable*>(p)->GetRange();range[0]=q[0];range[1]=q[1]; } }
}

extern "C" {
API void vtkLookupTable_GetColor(void* p,double v,double* rgb) { if(!rgb)return; for(int j=0;j<3;++j)rgb[j]=-1.; if(p) static_cast<vtkLookupTable*>(p)->GetColor(v,rgb); }
}

extern "C" {
API double vtkLookupTable_GetOpacity(void* p,double v) { return p ? static_cast<vtkLookupTable*>(p)->GetOpacity(v) : -1.; }
}

// Native VTK API extension: vtkLookupTable::SetHueRange.
#include <vtkLookupTable.h>
#if defined(_WIN32)
#define FORVTK_EA_API __declspec(dllexport)
#else
#define FORVTK_EA_API
#endif
extern "C" FORVTK_EA_API void vtkLookupTable_SetHueRange(void* p, double lo, double hi) {
    if (p) static_cast<vtkLookupTable*>(p)->SetHueRange(lo, hi);
}

// native vtkLookupTable table operations for the OOP Fortran SDK.
#include <vtkLookupTable.h>

#if defined(_WIN32)
#define FORVTK_LUT_API __declspec(dllexport)
#else
#define FORVTK_LUT_API
#endif

extern "C" {

FORVTK_LUT_API void vtkLookupTable_SetNumberOfTableValues(void* p, int count) {
    if (p && count > 0) {
        static_cast<vtkLookupTable*>(p)->SetNumberOfTableValues(count);
    }
}

FORVTK_LUT_API void vtkLookupTable_SetTableValue(
    void* p, int index, double r, double g, double b, double a) {
    if (p && index >= 0) {
        static_cast<vtkLookupTable*>(p)->SetTableValue(index, r, g, b, a);
    }
}

FORVTK_LUT_API void vtkLookupTable_GetTableValue(void* p, int index, double* rgba) {
    if (!rgba) return;
    for (int i = 0; i < 4; ++i) rgba[i] = 0.0;
    if (p && index >= 0) {
        static_cast<vtkLookupTable*>(p)->GetTableValue(index, rgba);
    }
}

FORVTK_LUT_API void vtkLookupTable_GetRange(void* p, double* range) {
    if (!range) return;
    range[0] = range[1] = 0.0;
    if (p) {
        const double* values = static_cast<vtkLookupTable*>(p)->GetRange();
        if (values) {
            range[0] = values[0];
            range[1] = values[1];
        }
    }
}

} // extern "C"
