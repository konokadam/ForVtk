// Native vtkFieldData ABI.
#include <vtkFieldData.h>
#include <vtkDataArray.h>

extern "C" {
__declspec(dllexport) void* fv_ld2_get_array(void* p,const char* name){
 if(!p||!name)return nullptr;
 auto* a=static_cast<vtkFieldData*>(p)->GetArray(name);
 if(a)a->Register(nullptr);
 return a;
}
}
