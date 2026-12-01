#include <vtkDoubleArray.h>

// Native vtkDoubleArray bridge; preserve existing ABI and behavior.
extern "C" {
#define API __declspec(dllexport)
API void* fv_double_new(){return vtkDoubleArray::New();}
API void fv_double_name(void* p,const char* n){if(p&&n)static_cast<vtkDoubleArray*>(p)->SetName(n);}
API void fv_double_components(void* p,int n){if(p&&n>0)static_cast<vtkDoubleArray*>(p)->SetNumberOfComponents(n);}
API int fv_double_getcomponents(void* p){return p?static_cast<vtkDoubleArray*>(p)->GetNumberOfComponents():-1;}
API long long fv_double_getntuples(void* p){return p?static_cast<vtkDoubleArray*>(p)->GetNumberOfTuples():-1;}
API long long fv_double_insert(void* p,const double* x,int n){
 if(!p||!x)return -1;auto a=static_cast<vtkDoubleArray*>(p);
 if(n!=a->GetNumberOfComponents())return -1;return a->InsertNextTuple(x);
}
API int fv_double_get(void* p,long long i,double* x,int n){
 if(!p||!x)return 0;auto a=static_cast<vtkDoubleArray*>(p);
 if(i<0||i>=a->GetNumberOfTuples()||n!=a->GetNumberOfComponents())return 0;
 a->GetTuple(i,x);return 1;
}
API int fv_double_set(void* p,long long i,const double* x,int n){
 if(!p||!x)return 0;auto a=static_cast<vtkDoubleArray*>(p);
 if(i<0||i>=a->GetNumberOfTuples()||n!=a->GetNumberOfComponents())return 0;
 a->SetTuple(i,x);return 1;
}
#undef API
}

// Indexed scalar access uses zero-based VTK identifiers.
extern "C" {
__declspec(dllexport) int fv_c4_double_resize(void* p, long long n) {
    if (!p || n < 0) return 0;
    auto* a = static_cast<vtkDoubleArray*>(p);
    a->SetNumberOfTuples(static_cast<vtkIdType>(n));
    return 1;
}
__declspec(dllexport) int fv_c4_double_set_value(void* p, long long i, double value) {
    if (!p || i < 0) return 0;
    auto* a = static_cast<vtkDoubleArray*>(p);
    if (i >= a->GetNumberOfValues()) return 0;
    a->SetValue(static_cast<vtkIdType>(i), value);
    return 1;
}
__declspec(dllexport) int fv_c4_double_get_value(void* p, long long i, double* value) {
    if (!p || !value || i < 0) return 0;
    auto* a = static_cast<vtkDoubleArray*>(p);
    if (i >= a->GetNumberOfValues()) return 0;
    *value = a->GetValue(static_cast<vtkIdType>(i));
    return 1;
}
}
