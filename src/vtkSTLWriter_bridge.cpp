#include <vtkSTLReader.h>
#include <vtkSTLWriter.h>
#include <vtkPolyData.h>
#include <vtkObjectBase.h>

extern "C" {
__declspec(dllexport) void* fv_ib_stl_writer_new() {return vtkSTLWriter::New();}
__declspec(dllexport) void fv_ib_stl_writer_file(void* p,const char* s) {if(p&&s)static_cast<vtkSTLWriter*>(p)->SetFileName(s);}
__declspec(dllexport) void fv_ib_stl_writer_input(void* p,void* d) {
 if(!p||!d)return;
 auto* data=vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(d));
 if(data)static_cast<vtkSTLWriter*>(p)->SetInputData(data);
}
__declspec(dllexport) void fv_ib_stl_writer_type(void* p,int binary) {
 if(!p)return;
 if(binary)static_cast<vtkSTLWriter*>(p)->SetFileTypeToBinary();
 else static_cast<vtkSTLWriter*>(p)->SetFileTypeToASCII();
}
__declspec(dllexport) int fv_ib_stl_writer_write(void* p) {return p?static_cast<vtkSTLWriter*>(p)->Write():0;}
}
