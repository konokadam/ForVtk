#include <vtkXMLReader.h>
#include <vtkXMLImageDataReader.h>
#include <vtkXMLRectilinearGridReader.h>
#include <vtkXMLStructuredGridReader.h>
#include <vtkDataObject.h>
#include <vtkDataSet.h>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>

// Internal dispatch for the existing structured XML reader ABI.
namespace {
vtkXMLReader* rdr(void* p,int k){if(!p)return nullptr;switch(k){case 1:return static_cast<vtkXMLImageDataReader*>(p);case 2:return static_cast<vtkXMLRectilinearGridReader*>(p);case 3:return static_cast<vtkXMLStructuredGridReader*>(p);default:return nullptr;}}
}

extern "C" {
#define API __declspec(dllexport)
API void* fv_struct_reader_new(int k){switch(k){case 1:return vtkXMLImageDataReader::New();case 2:return vtkXMLRectilinearGridReader::New();case 3:return vtkXMLStructuredGridReader::New();default:return nullptr;}}
API void fv_struct_reader_file(void* p,int k,const char* s){auto q=rdr(p,k);if(q&&s)q->SetFileName(s);}
API int fv_struct_reader_update(void* p,int k){
    auto q=rdr(p,k);
    if(!q || !q->GetFileName() || !q->CanReadFile(q->GetFileName()))
        return 0;

    q->Update();
    return q->GetOutputDataObject(0) != nullptr;
}
API void* fv_struct_reader_output(void* p,int k){
    auto q=rdr(p,k);
    if(!q) return nullptr;

    vtkDataObject* output=q->GetOutputDataObject(0);
    if(!output) return nullptr;

    vtkDataSet* data = nullptr;
    switch(k) {
    case 1: data = vtkImageData::SafeDownCast(output); break;
    case 2: data = vtkRectilinearGrid::SafeDownCast(output); break;
    case 3: data = vtkStructuredGrid::SafeDownCast(output); break;
    default: return nullptr;
    }
    if(!data) return nullptr;
    data->Register(nullptr);
    return data;
}
}
