#include <vtkXMLMultiBlockDataReader.h>
#include <vtkMultiBlockDataSet.h>

// Preserve existing C ABI and VTK reference ownership.
extern "C" {
__declspec(dllexport) void* fv_mb_reader_new(){return vtkXMLMultiBlockDataReader::New();}
__declspec(dllexport) void fv_mb_reader_file(void* p,const char* s){if(p&&s)static_cast<vtkXMLMultiBlockDataReader*>(p)->SetFileName(s);}
__declspec(dllexport) int fv_mb_reader_update(void* p){
 if(!p)return 0;auto* r=static_cast<vtkXMLMultiBlockDataReader*>(p);
 if(!r->GetFileName()||!r->CanReadFile(r->GetFileName()))return 0;
 r->Update();return r->GetOutput()!=nullptr;
}
__declspec(dllexport) void* fv_mb_reader_output(void* p){
 if(!p)return nullptr;auto* output=static_cast<vtkXMLMultiBlockDataReader*>(p)->GetOutput();
 if(!output)return nullptr;
 // Transfer one retained reference to the Fortran wrapper.
 output->Register(nullptr);
 return output;
}
}
