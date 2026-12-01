// Native vtkScalarBarActor ABI.
#include <vtkScalarBarActor.h>
#include <vtkLookupTable.h>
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

