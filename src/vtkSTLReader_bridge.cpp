#include <vtkSTLReader.h>
#include <vtkSTLWriter.h>
#include <vtkPolyData.h>
#include <vtkObjectBase.h>

extern "C" {
__declspec(dllexport) void* fv_ib_stl_reader_new() { return vtkSTLReader::New(); }
__declspec(dllexport) void fv_ib_stl_reader_file(void* p,const char* s) { if(p&&s) static_cast<vtkSTLReader*>(p)->SetFileName(s); }
__declspec(dllexport) int fv_ib_stl_reader_update(void* p) {
 if(!p)return 0;
 auto* r=static_cast<vtkSTLReader*>(p);r->Update();
 return r->GetOutput()!=nullptr && r->GetErrorCode()==0 && r->GetOutput()->GetNumberOfCells()>0 ? 1:0;
}
__declspec(dllexport) void* fv_ib_stl_reader_output(void* p) {
 if(!p)return nullptr;
 auto* d=static_cast<vtkSTLReader*>(p)->GetOutput();if(!d)return nullptr;
 auto* result=vtkPolyData::New();result->ShallowCopy(d);return result;
}
}
