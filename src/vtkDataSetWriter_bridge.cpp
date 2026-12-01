#include <vtkDataSetReader.h>
#include <vtkDataSetWriter.h>
#include <vtkDataSet.h>
#include <vtkUnstructuredGrid.h>
#include <vtkPolyData.h>
#include <vtkStructuredGrid.h>
#include <vtkObjectBase.h>
#include <cstdio>

extern "C" {
__declspec(dllexport) void* fv_hb_writer_new() {return vtkDataSetWriter::New();}
__declspec(dllexport) void fv_hb_writer_file(void* p,const char* s) {if(p&&s)static_cast<vtkDataSetWriter*>(p)->SetFileName(s);}
__declspec(dllexport) void fv_hb_writer_input(void* p,void* d,int kind) {
 if(!p||!d)return;
 vtkDataSet* data=nullptr;
 if(kind==1)data=vtkUnstructuredGrid::SafeDownCast(static_cast<vtkObjectBase*>(d));
 if(kind==2)data=vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(d));
 if(kind==3)data=vtkStructuredGrid::SafeDownCast(static_cast<vtkObjectBase*>(d));
 if(data)static_cast<vtkDataSetWriter*>(p)->SetInputData(data);
}
__declspec(dllexport) void fv_hb_writer_type(void* p,int binary) {
 if(!p)return;
 if(binary)static_cast<vtkDataSetWriter*>(p)->SetFileTypeToBinary();
 else static_cast<vtkDataSetWriter*>(p)->SetFileTypeToASCII();
}
__declspec(dllexport) int fv_hb_writer_write(void* p) {return p?static_cast<vtkDataSetWriter*>(p)->Write():0;}
}
