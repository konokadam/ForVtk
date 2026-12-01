// Native vtkDataArray ABI.
#include <vtkDataArray.h>

extern "C" {
__declspec(dllexport) int fv_ld2_components(void* p){
 return p?static_cast<vtkDataArray*>(p)->GetNumberOfComponents():-1;
}
__declspec(dllexport) long long fv_ld2_tuples(void* p){
 return p?static_cast<long long>(static_cast<vtkDataArray*>(p)->GetNumberOfTuples()):-1;
}
__declspec(dllexport) int fv_ld2_component(void* p,long long i,int j,double* v){
 if(!p||!v)return 0;
 auto* a=static_cast<vtkDataArray*>(p);
 if(i<0||i>=a->GetNumberOfTuples()||j<0||j>=a->GetNumberOfComponents())return 0;
 *v=a->GetComponent(static_cast<vtkIdType>(i),j);return 1;
}
}
