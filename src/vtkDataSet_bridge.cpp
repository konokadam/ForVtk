// Native vtkDataSet ABI and dataset scalar extraction helper.
#include <vtkDataObject.h>
#include <vtkDataSet.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataArray.h>

extern "C" {
__declspec(dllexport) long long fv_ld1_ds_np(void* p) {
 auto* d=vtkDataSet::SafeDownCast(static_cast<vtkDataObject*>(p));
 return d?static_cast<long long>(d->GetNumberOfPoints()):-1;
}

__declspec(dllexport) long long fv_ld1_ds_nc(void* p) {
 auto* d=vtkDataSet::SafeDownCast(static_cast<vtkDataObject*>(p));
 return d?static_cast<long long>(d->GetNumberOfCells()):-1;
}

__declspec(dllexport) int fv_ld1_ds_point(void* p,long long i,double* xyz) {
 auto* d=vtkDataSet::SafeDownCast(static_cast<vtkDataObject*>(p));
 if(!d||!xyz||i<0||i>=d->GetNumberOfPoints())return 0;
 d->GetPoint(static_cast<vtkIdType>(i),xyz);return 1;
}

__declspec(dllexport) int fv_ld1_ds_scalar(void* p,int association,const char* name,long long i,double* v) {
 auto* d=vtkDataSet::SafeDownCast(static_cast<vtkDataObject*>(p));
 if(!d||!name||!v||i<0)return 0;
 vtkDataArray* a=nullptr;
 if(association==0)a=d->GetPointData()->GetArray(name);
 else if(association==1)a=d->GetCellData()->GetArray(name);
 else return 0;
 if(!a||a->GetNumberOfComponents()!=1||i>=a->GetNumberOfTuples())return 0;
 *v=a->GetComponent(static_cast<vtkIdType>(i),0);return 1;
}

__declspec(dllexport) void* fv_ld2_pointdata(void* p){
 auto* d=vtkDataSet::SafeDownCast(static_cast<vtkDataObject*>(p));
 if(!d||!d->GetPointData())return nullptr;
 auto* a=d->GetPointData();a->Register(nullptr);return a;
}

__declspec(dllexport) void* fv_ld2_celldata(void* p){
 auto* d=vtkDataSet::SafeDownCast(static_cast<vtkDataObject*>(p));
 if(!d||!d->GetCellData())return nullptr;
 auto* a=d->GetCellData();a->Register(nullptr);return a;
}
}
