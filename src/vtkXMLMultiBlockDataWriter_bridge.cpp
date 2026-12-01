#include <vtkXMLMultiBlockDataWriter.h>
#include <vtkMultiBlockDataSet.h>

// Preserve existing C ABI and VTK reference ownership.
extern "C" {
__declspec(dllexport) void* fv_mb_writer_new(){return vtkXMLMultiBlockDataWriter::New();}
__declspec(dllexport) void fv_mb_writer_file(void* p,const char* s){if(p&&s)static_cast<vtkXMLMultiBlockDataWriter*>(p)->SetFileName(s);}
__declspec(dllexport) void fv_mb_writer_input(void* p,void* q){if(p&&q)static_cast<vtkXMLMultiBlockDataWriter*>(p)->SetInputData(static_cast<vtkMultiBlockDataSet*>(q));}
__declspec(dllexport) int fv_mb_writer_write(void* p){return p?static_cast<vtkXMLMultiBlockDataWriter*>(p)->Write():0;}
}
