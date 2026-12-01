#include <vtkXMLUnstructuredGridWriter.h>
#include <vtkUnstructuredGrid.h>

// Native vtkXMLUnstructuredGridWriter bridge; existing C ABI and ownership are retained.
extern "C" {
#define API __declspec(dllexport)
API void* fv_writer_new(){return vtkXMLUnstructuredGridWriter::New();}
API void fv_writer_file(void* w,const char* s){if(w&&s)static_cast<vtkXMLUnstructuredGridWriter*>(w)->SetFileName(s);}
API void fv_writer_input(void* w,void* g){
 if(w&&g)static_cast<vtkXMLUnstructuredGridWriter*>(w)->SetInputData(static_cast<vtkUnstructuredGrid*>(g));
}
API int fv_writer_write(void* w){return w?static_cast<vtkXMLUnstructuredGridWriter*>(w)->Write():0;}
#undef API
}
