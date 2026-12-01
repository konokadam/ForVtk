#include <vtkXMLPolyDataReader.h>
#include <vtkPolyData.h>

// Native vtkXMLPolyDataReader bridge; existing C ABI and ownership are retained.
extern "C" {
#define API __declspec(dllexport)
API void* fv_poly_reader_new(){return vtkXMLPolyDataReader::New();}
API void fv_poly_reader_file(void* r,const char* s){if(r&&s)static_cast<vtkXMLPolyDataReader*>(r)->SetFileName(s);}
API int fv_poly_reader_update(void* r){if(!r)return 0;auto q=static_cast<vtkXMLPolyDataReader*>(r);if(!q->GetFileName()||!q->CanReadFile(q->GetFileName()))return 0;q->Update();return q->GetOutput()!=nullptr;}
API void* fv_poly_reader_output(void* r){if(!r)return nullptr;auto q=static_cast<vtkXMLPolyDataReader*>(r)->GetOutput();if(!q)return nullptr;q->Register(nullptr);return q;}
#undef API
}
