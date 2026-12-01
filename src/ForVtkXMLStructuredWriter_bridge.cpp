#include <vtkXMLWriter.h>
#include <vtkXMLImageDataWriter.h>
#include <vtkXMLRectilinearGridWriter.h>
#include <vtkXMLStructuredGridWriter.h>
#include <vtkDataSet.h>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>

// Internal dispatch by 1=ImageData, 2=RectilinearGrid, 3=StructuredGrid.
// Preserve the existing writer ownership and input semantics.
namespace {
vtkDataSet* ds(void* p,int k){
 if(!p)return nullptr;
 switch(k){case 1:return static_cast<vtkImageData*>(p);case 2:return static_cast<vtkRectilinearGrid*>(p);case 3:return static_cast<vtkStructuredGrid*>(p);default:return nullptr;}
}
vtkXMLWriter* wtr(void* p,int k){if(!p)return nullptr;switch(k){case 1:return static_cast<vtkXMLImageDataWriter*>(p);case 2:return static_cast<vtkXMLRectilinearGridWriter*>(p);case 3:return static_cast<vtkXMLStructuredGridWriter*>(p);default:return nullptr;}}
}
extern "C" {
#define API __declspec(dllexport)
API void* fv_struct_writer_new(int k){switch(k){case 1:return vtkXMLImageDataWriter::New();case 2:return vtkXMLRectilinearGridWriter::New();case 3:return vtkXMLStructuredGridWriter::New();default:return nullptr;}}
API void fv_struct_writer_file(void* p,int k,const char* s){auto q=wtr(p,k);if(q&&s)q->SetFileName(s);}
API void fv_struct_writer_input(void* p,int k,void* d){auto q=wtr(p,k);auto data=ds(d,k);if(q&&data)q->SetInputData(data);}
API int fv_struct_writer_write(void* p,int k){auto q=wtr(p,k);return q?q->Write():0;}
}
