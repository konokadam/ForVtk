// RC2G-D: Parallel XML writers (single piece smoke test).
#include <vtkXMLPUnstructuredGridWriter.h>
#include <vtkXMLPPolyDataWriter.h>
#include <vtkUnstructuredGrid.h>
#include <vtkPolyData.h>
extern "C" {
__declspec(dllexport) void* fv_pw_new(int k) {
 if(k==1)return vtkXMLPUnstructuredGridWriter::New();
 if(k==2)return vtkXMLPPolyDataWriter::New();
 return nullptr;
}
__declspec(dllexport) void fv_pw_file(void* p,int k,const char* s){
 if(!p||!s)return;
 if(k==1)static_cast<vtkXMLPUnstructuredGridWriter*>(p)->SetFileName(s);
 if(k==2)static_cast<vtkXMLPPolyDataWriter*>(p)->SetFileName(s);
}
__declspec(dllexport) void fv_pw_input(void* p,int k,void* d){
 if(!p||!d)return;
 if(k==1)static_cast<vtkXMLPUnstructuredGridWriter*>(p)->SetInputData(static_cast<vtkUnstructuredGrid*>(d));
 if(k==2)static_cast<vtkXMLPPolyDataWriter*>(p)->SetInputData(static_cast<vtkPolyData*>(d));
}
__declspec(dllexport) void fv_pw_pieces(void* p,int k,int n){
 if(!p||n<1)return;
 if(k==1){auto* w=static_cast<vtkXMLPUnstructuredGridWriter*>(p);w->SetNumberOfPieces(n);w->SetStartPiece(0);w->SetEndPiece(n-1);w->SetWriteSummaryFile(1);}
 if(k==2){auto* w=static_cast<vtkXMLPPolyDataWriter*>(p);w->SetNumberOfPieces(n);w->SetStartPiece(0);w->SetEndPiece(n-1);w->SetWriteSummaryFile(1);}
}
__declspec(dllexport) int fv_pw_write(void* p,int k){
 if(!p)return 0;
 if(k==1)return static_cast<vtkXMLPUnstructuredGridWriter*>(p)->Write();
 if(k==2)return static_cast<vtkXMLPPolyDataWriter*>(p)->Write();
 return 0;
}
}
