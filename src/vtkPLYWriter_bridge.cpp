#include <vtkPLYReader.h>
#include <vtkPLYWriter.h>
#include <vtkPolyData.h>
#include <vtkObjectBase.h>

extern "C" {
__declspec(dllexport) void* fv_jb_ply_writer_new() {return vtkPLYWriter::New();}
__declspec(dllexport) void fv_jb_ply_writer_file(void* p,const char* s) {if(p&&s)static_cast<vtkPLYWriter*>(p)->SetFileName(s);}
__declspec(dllexport) void fv_jb_ply_writer_input(void* p,void* d) {
 if(!p||!d)return;
 auto* data=vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(d));
 if(data)static_cast<vtkPLYWriter*>(p)->SetInputData(data);
}
__declspec(dllexport) void fv_jb_ply_writer_type(void* p,int binary) {
 if(!p)return;
 if(binary)static_cast<vtkPLYWriter*>(p)->SetFileTypeToBinary();
 else static_cast<vtkPLYWriter*>(p)->SetFileTypeToASCII();
}
__declspec(dllexport) int fv_jb_ply_writer_write(void* p) {return p?static_cast<vtkPLYWriter*>(p)->Write():0;}
}
