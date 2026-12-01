// BEGIN inlined: #include "rc2lb_ensight_bridge.inc"
// Include outside an existing extern "C" block in src/bridge.cpp.
#include <vtkEnSightGoldReader.h>
#include <vtkMultiBlockDataSet.h>
#include <vtkDataSet.h>
#include <vtkDataObjectTreeIterator.h>
#include <vtkSmartPointer.h>
#include <vtkErrorCode.h>
extern "C" {
__declspec(dllexport) void* fv_lb_ensight_new() { return vtkEnSightGoldReader::New(); }
__declspec(dllexport) void fv_lb_ensight_case(void* p,const char* s) {
 if(p&&s) static_cast<vtkEnSightGoldReader*>(p)->SetCaseFileName(s);
}
__declspec(dllexport) void fv_lb_ensight_geometry(void* p,int* np,int* nc) {
 if(np)*np=0; if(nc)*nc=0;
 if(!p||!np||!nc)return;
 auto* mb=static_cast<vtkEnSightGoldReader*>(p)->GetOutput();
 if(!mb)return;
 vtkSmartPointer<vtkDataObjectTreeIterator> it;
 it.TakeReference(mb->NewTreeIterator());
 it->VisitOnlyLeavesOn();it->SkipEmptyNodesOn();
 for(it->InitTraversal();!it->IsDoneWithTraversal();it->GoToNextItem()) {
  if(auto* d=vtkDataSet::SafeDownCast(it->GetCurrentDataObject())) {
   *np+=static_cast<int>(d->GetNumberOfPoints());
   *nc+=static_cast<int>(d->GetNumberOfCells());
  }
 }
}
__declspec(dllexport) int fv_lb_ensight_update(void* p) {
 if(!p)return 0;
 auto* r=static_cast<vtkEnSightGoldReader*>(p);
 r->Update();
 int np=0,nc=0;fv_lb_ensight_geometry(p,&np,&nc);
 return r->GetErrorCode()==vtkErrorCode::NoError && np>0 && nc>0 ? 1:0;
}
__declspec(dllexport) void* fv_lb_ensight_output(void* p) {
 if(!p)return nullptr;
 auto* mb=static_cast<vtkEnSightGoldReader*>(p)->GetOutput();
 if(!mb)return nullptr;
 mb->Register(nullptr);return mb;
}
}
// END inlined: src/rc2lb_ensight_bridge.inc

// BEGIN inlined: #include "rc2lc2_ensight_bridge.inc"
// RC2L-C2: include in bridge.cpp OUTSIDE any existing extern "C" block.
#include <vtkEnSightGoldReader.h>
#include <vtkMultiBlockDataSet.h>
#include <vtkCompositeDataIterator.h>
#include <vtkDataSet.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataArray.h>
#include <vtkSmartPointer.h>
#include <cstring>
namespace rc2lc2 {
static vtkDataSet* part(void* reader, int index) {
 if (!reader || index<0) return nullptr;
 auto* root=static_cast<vtkEnSightGoldReader*>(reader)->GetOutput();
 if (!root) return nullptr;
 vtkSmartPointer<vtkCompositeDataIterator> it;
 it.TakeReference(root->NewIterator()); it->SkipEmptyNodesOn();
 int n=0;
 for(it->InitTraversal();!it->IsDoneWithTraversal();it->GoToNextItem()) {
   auto* ds=vtkDataSet::SafeDownCast(it->GetCurrentDataObject());
   if(ds && n++==index) return ds;
 }
 return nullptr;
}
}
extern "C" {
__declspec(dllexport) int fv_lc2_ensight_part_count(void* reader) {
 if(!reader) return -1;
 auto* root=static_cast<vtkEnSightGoldReader*>(reader)->GetOutput();
 if(!root) return -1;
 vtkSmartPointer<vtkCompositeDataIterator> it;
 it.TakeReference(root->NewIterator()); it->SkipEmptyNodesOn();
 int n=0;
 for(it->InitTraversal();!it->IsDoneWithTraversal();it->GoToNextItem())
   if(vtkDataSet::SafeDownCast(it->GetCurrentDataObject())) ++n;
 return n;
}
__declspec(dllexport) int fv_lc2_ensight_part_info(void* reader,int index,int* np,int* nc,double* x0) {
 if(!np||!nc||!x0) return 0;
 *np=0;*nc=0;*x0=0;
 auto* ds=rc2lc2::part(reader,index);
 if(!ds||ds->GetNumberOfPoints()<1) return 0;
 *np=static_cast<int>(ds->GetNumberOfPoints());
 *nc=static_cast<int>(ds->GetNumberOfCells());
 *x0=ds->GetPoint(0)[0];return 1;
}
__declspec(dllexport) int fv_lc2_ensight_scalar(void* reader,int index,int association,const char* name,int tuple,double* value) {
 if(!name||!value||tuple<0) return 0;
 auto* ds=rc2lc2::part(reader,index);if(!ds)return 0;
 vtkDataArray* a=nullptr;
 if(association==0) a=ds->GetPointData()->GetArray(name);
 else if(association==1) a=ds->GetCellData()->GetArray(name);
 else return 0;
 if(!a||a->GetNumberOfComponents()!=1||tuple>=a->GetNumberOfTuples())return 0;
 *value=a->GetComponent(tuple,0);return 1;
}
}
// END inlined: src/rc2lc2_ensight_bridge.inc
