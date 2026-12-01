// Shared ABI dispatch for parallel unstructured-grid and polydata XML readers.
#include <vtkXMLPUnstructuredGridReader.h>
#include <vtkXMLPPolyDataReader.h>
#include <vtkUnstructuredGrid.h>
#include <vtkPolyData.h>
#include <vtkSmartPointer.h>
extern "C" {
__declspec(dllexport) void* fv_pg_reader_new(int kind){
  if(kind==1)return vtkXMLPUnstructuredGridReader::New();
  if(kind==2)return vtkXMLPPolyDataReader::New();
  return nullptr;
}
__declspec(dllexport) void fv_pg_reader_file(void* p,int kind,const char* name){
  if(!p||!name)return;
  if(kind==1)static_cast<vtkXMLPUnstructuredGridReader*>(p)->SetFileName(name);
  if(kind==2)static_cast<vtkXMLPPolyDataReader*>(p)->SetFileName(name);
}
__declspec(dllexport) int fv_pg_reader_update(void* p,int kind){
  if(!p)return 0;
  if(kind==1){auto* r=static_cast<vtkXMLPUnstructuredGridReader*>(p);
    if(!r->GetFileName()||!r->CanReadFile(r->GetFileName()))return 0;
    r->Update();return r->GetOutput()!=nullptr;}
  if(kind==2){auto* r=static_cast<vtkXMLPPolyDataReader*>(p);
    if(!r->GetFileName()||!r->CanReadFile(r->GetFileName()))return 0;
    r->Update();return r->GetOutput()!=nullptr;}
  return 0;
}
__declspec(dllexport) void* fv_pg_reader_output(void* p,int kind){
  if(!p)return nullptr;
  if(kind==1){auto* r=static_cast<vtkXMLPUnstructuredGridReader*>(p);
    auto* d=r->GetOutput();if(!d)return nullptr;
    d->Register(nullptr);return d;}
  if(kind==2){auto* r=static_cast<vtkXMLPPolyDataReader*>(p);
    auto* d=r->GetOutput();if(!d)return nullptr;
    d->Register(nullptr);return d;}
  return nullptr;
}
}
