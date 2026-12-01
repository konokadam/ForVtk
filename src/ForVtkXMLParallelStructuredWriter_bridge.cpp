// RC2G-D2: structured Parallel XML writers; include OUTSIDE existing extern "C".
#include <vtkXMLPImageDataWriter.h>
#include <vtkXMLPRectilinearGridWriter.h>
#include <vtkXMLPStructuredGridWriter.h>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
extern "C" {
__declspec(dllexport) void* fv_psw_new(int k) {
 switch(k) {
 case 1: return vtkXMLPImageDataWriter::New();
 case 2: return vtkXMLPRectilinearGridWriter::New();
 case 3: return vtkXMLPStructuredGridWriter::New();
 default: return nullptr;
 }
}
__declspec(dllexport) void fv_psw_file(void* p,int k,const char* s) {
 if(!p||!s)return;
 switch(k) {
 case 1: static_cast<vtkXMLPImageDataWriter*>(p)->SetFileName(s);break;
 case 2: static_cast<vtkXMLPRectilinearGridWriter*>(p)->SetFileName(s);break;
 case 3: static_cast<vtkXMLPStructuredGridWriter*>(p)->SetFileName(s);break;
 }
}
__declspec(dllexport) void fv_psw_input(void* p,int k,void* d) {
 if(!p||!d)return;
 switch(k) {
 case 1: static_cast<vtkXMLPImageDataWriter*>(p)->SetInputData(static_cast<vtkImageData*>(d));break;
 case 2: static_cast<vtkXMLPRectilinearGridWriter*>(p)->SetInputData(static_cast<vtkRectilinearGrid*>(d));break;
 case 3: static_cast<vtkXMLPStructuredGridWriter*>(p)->SetInputData(static_cast<vtkStructuredGrid*>(d));break;
 }
}
__declspec(dllexport) void fv_psw_pieces(void* p,int k,int n) {
 if(!p||n<1)return;
 switch(k) {
 case 1: {auto* w=static_cast<vtkXMLPImageDataWriter*>(p);w->SetNumberOfPieces(n);w->SetStartPiece(0);w->SetEndPiece(n-1);w->SetWriteSummaryFile(1);break;}
 case 2: {auto* w=static_cast<vtkXMLPRectilinearGridWriter*>(p);w->SetNumberOfPieces(n);w->SetStartPiece(0);w->SetEndPiece(n-1);w->SetWriteSummaryFile(1);break;}
 case 3: {auto* w=static_cast<vtkXMLPStructuredGridWriter*>(p);w->SetNumberOfPieces(n);w->SetStartPiece(0);w->SetEndPiece(n-1);w->SetWriteSummaryFile(1);break;}
 }
}
__declspec(dllexport) int fv_psw_write(void* p,int k) {
 if(!p)return 0;
 switch(k) {
 case 1:return static_cast<vtkXMLPImageDataWriter*>(p)->Write();
 case 2:return static_cast<vtkXMLPRectilinearGridWriter*>(p)->Write();
 case 3:return static_cast<vtkXMLPStructuredGridWriter*>(p)->Write();
 default:return 0;
 }
}
}
