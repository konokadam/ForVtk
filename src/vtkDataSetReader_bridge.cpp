#include <vtkDataSetReader.h>
#include <vtkDataSetWriter.h>
#include <vtkDataSet.h>
#include <vtkUnstructuredGrid.h>
#include <vtkPolyData.h>
#include <vtkStructuredGrid.h>
#include <vtkObjectBase.h>
#include <cstdio>

extern "C" {
__declspec(dllexport) void* fv_hb_reader_new() { return vtkDataSetReader::New(); }
__declspec(dllexport) void fv_hb_reader_file(void* p,const char* s) { if(p&&s) static_cast<vtkDataSetReader*>(p)->SetFileName(s); }
__declspec(dllexport) int fv_hb_reader_update(void* p) {
 if(!p)return 0;
 auto* r=static_cast<vtkDataSetReader*>(p);
 r->Update();
 return r->GetOutput()!=nullptr && r->GetErrorCode()==0 ? 1:0;
}
__declspec(dllexport) int fv_hb_reader_type(void* p) {
 if(!p)return 0;
 auto* d=static_cast<vtkDataSetReader*>(p)->GetOutput();
 if(vtkUnstructuredGrid::SafeDownCast(d))return 1;
 if(vtkPolyData::SafeDownCast(d))return 2;
 if(vtkStructuredGrid::SafeDownCast(d))return 3;
 return 0;
}
__declspec(dllexport) void* fv_hb_reader_output(void* p,int kind) {
 if(!p)return nullptr;
 auto* d=static_cast<vtkDataSetReader*>(p)->GetOutput();
 vtkDataSet* result=nullptr;
 if(kind==1 && vtkUnstructuredGrid::SafeDownCast(d))result=vtkUnstructuredGrid::New();
 if(kind==2 && vtkPolyData::SafeDownCast(d))result=vtkPolyData::New();
 if(kind==3 && vtkStructuredGrid::SafeDownCast(d))result=vtkStructuredGrid::New();
 if(result)result->ShallowCopy(d);
 return result;
}
}
