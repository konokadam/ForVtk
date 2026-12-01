#include <vtkXMLPolyDataWriter.h>
#include <vtkPolyData.h>

// Native vtkXMLPolyDataWriter bridge; existing C ABI and ownership are retained.
extern "C" {
#define API __declspec(dllexport)
API void* fv_poly_writer_new(){return vtkXMLPolyDataWriter::New();}
API void fv_poly_writer_file(void* w,const char* s){if(w&&s)static_cast<vtkXMLPolyDataWriter*>(w)->SetFileName(s);}
API void fv_poly_writer_input(void* w,void* g){if(w&&g)static_cast<vtkXMLPolyDataWriter*>(w)->SetInputData(static_cast<vtkPolyData*>(g));}
API int fv_poly_writer_write(void* w){return w?static_cast<vtkXMLPolyDataWriter*>(w)->Write():0;}
#undef API
}
