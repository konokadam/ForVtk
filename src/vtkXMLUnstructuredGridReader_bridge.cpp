#include <vtkXMLUnstructuredGridReader.h>
#include <vtkUnstructuredGrid.h>

// Native vtkXMLUnstructuredGridReader bridge; existing C ABI and ownership are retained.
extern "C" {
#define API __declspec(dllexport)
API void* fv_reader_new(){return vtkXMLUnstructuredGridReader::New();}
API void fv_reader_file(void* r,const char* s){if(r&&s)static_cast<vtkXMLUnstructuredGridReader*>(r)->SetFileName(s);}
API int fv_reader_update(void* r){
 if(!r)return 0;auto q=static_cast<vtkXMLUnstructuredGridReader*>(r);
 if(!q->GetFileName()||!q->CanReadFile(q->GetFileName()))return 0;
 q->Update();return q->GetOutput()!=nullptr;
}
API void* fv_reader_output(void* r){
 if(!r)return nullptr;auto q=static_cast<vtkXMLUnstructuredGridReader*>(r)->GetOutput();
 if(!q)return nullptr;q->Register(nullptr);return q;
}
#undef API
}
