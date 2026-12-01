#include <vtkMultiBlockDataSet.h>
#include <vtkCompositeDataSet.h>
#include <vtkInformation.h>
#include <vtkDataObject.h>
#include <vtkObjectBase.h>
#include <cstring>

// Preserve existing C ABI and VTK reference ownership.
extern "C" {
__declspec(dllexport) void* fv_mb_new(){return vtkMultiBlockDataSet::New();}
__declspec(dllexport) void fv_mb_resize(void* p,long long n){if(p&&n>=0)static_cast<vtkMultiBlockDataSet*>(p)->SetNumberOfBlocks(static_cast<unsigned int>(n));}
__declspec(dllexport) long long fv_mb_count(void* p){return p?static_cast<vtkMultiBlockDataSet*>(p)->GetNumberOfBlocks():-1;}
__declspec(dllexport) int fv_mb_set(void* p,long long i,void* b){
 if(!p||!b||i<0||i>=static_cast<vtkMultiBlockDataSet*>(p)->GetNumberOfBlocks())return 0;
 auto* obj=static_cast<vtkObjectBase*>(b);
 auto* data=vtkDataObject::SafeDownCast(obj);
 if(!data)return 0;
 // VTK retains the original block reference.
 static_cast<vtkMultiBlockDataSet*>(p)->SetBlock(static_cast<unsigned int>(i),data);return 1;
}
__declspec(dllexport) void* fv_mb_get(void* p,long long i){
 if(!p||i<0||i>=static_cast<vtkMultiBlockDataSet*>(p)->GetNumberOfBlocks())return nullptr;
 auto* data=static_cast<vtkMultiBlockDataSet*>(p)->GetBlock(static_cast<unsigned int>(i));
 if(!data)return nullptr;
 // Transfer one retained reference to the owning Fortran wrapper.
 data->Register(nullptr);
 return data;
}
// Internal typed acquisition; retain only after native type validation.
__declspec(dllexport) void* fv_mb_get_typed(void* p, long long i, const char* type){
    if (!p || !type || i < 0) return nullptr;
    auto* mb = static_cast<vtkMultiBlockDataSet*>(p);
    if (i >= mb->GetNumberOfBlocks()) return nullptr;
    auto* data = mb->GetBlock(static_cast<unsigned int>(i));
    if (!data || !data->IsA(type)) return nullptr;
    data->Register(nullptr);
    return data;
}
__declspec(dllexport) int fv_mb_type(void* p,long long i){
 if(!p||i<0||i>=static_cast<vtkMultiBlockDataSet*>(p)->GetNumberOfBlocks())return 0;
 auto* d=static_cast<vtkMultiBlockDataSet*>(p)->GetBlock(static_cast<unsigned int>(i));
 return d?d->GetDataObjectType():0;
}
__declspec(dllexport) int fv_mb_name(void* p,long long i,const char* s){
 if(!p||!s||i<0||i>=static_cast<vtkMultiBlockDataSet*>(p)->GetNumberOfBlocks())return 0;
 auto* mb=static_cast<vtkMultiBlockDataSet*>(p);
 mb->GetMetaData(static_cast<unsigned int>(i))->Set(vtkCompositeDataSet::NAME(),s);return 1;
}
__declspec(dllexport) int fv_mb_get_name(void* p,long long i,char* s,int cap){
 if(!p||!s||cap<1||i<0||i>=static_cast<vtkMultiBlockDataSet*>(p)->GetNumberOfBlocks())return 0;
 auto* mb=static_cast<vtkMultiBlockDataSet*>(p);
 if(!mb->HasMetaData(static_cast<unsigned int>(i)))return 0;
 auto* meta=mb->GetMetaData(static_cast<unsigned int>(i));
 if(!meta||!meta->Has(vtkCompositeDataSet::NAME()))return 0;
 auto* name=meta->Get(vtkCompositeDataSet::NAME());
 if(!name)return 0;
 std::strncpy(s,name,static_cast<size_t>(cap-1));s[cap-1]='\0';return 1;
}
}
