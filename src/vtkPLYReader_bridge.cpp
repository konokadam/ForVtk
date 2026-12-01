#include <vtkPLYReader.h>
#include <vtkPLYWriter.h>
#include <vtkPolyData.h>
#include <vtkObjectBase.h>

extern "C" {
__declspec(dllexport) void* fv_jb_ply_reader_new() { return vtkPLYReader::New(); }
__declspec(dllexport) void fv_jb_ply_reader_file(void* p,const char* s) { if(p&&s) static_cast<vtkPLYReader*>(p)->SetFileName(s); }
__declspec(dllexport) int fv_jb_ply_reader_update(void* p) {
 if(!p)return 0;
 auto* r=static_cast<vtkPLYReader*>(p);r->Update();
 return r->GetOutput()!=nullptr && r->GetErrorCode()==0 && r->GetOutput()->GetNumberOfCells()>0 ? 1:0;
}
__declspec(dllexport) void* fv_jb_ply_reader_output(void* p) {
 if(!p)return nullptr;
 auto* d=static_cast<vtkPLYReader*>(p)->GetOutput();if(!d)return nullptr;
 auto* result=vtkPolyData::New();result->ShallowCopy(d);return result;
}
}
