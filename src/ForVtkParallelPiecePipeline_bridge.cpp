#include <cstdio>
#include <vtkCellTypes.h>
#include <vector>
#include <cstdio>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkXMLImageDataReader.h>
#include <vtkXMLImageDataWriter.h>
#include <vtkXMLRectilinearGridReader.h>
#include <vtkXMLRectilinearGridWriter.h>
#include <vtkXMLStructuredGridReader.h>
#include <vtkXMLStructuredGridWriter.h>
#include <vtkDataSet.h>
#include <vtkXMLReader.h>
#include <vtkXMLWriter.h>
#include <vtkPolyData.h>
#include <vtkCellArray.h>
#include <vtkXMLPolyDataReader.h>
#include <vtkXMLPolyDataWriter.h>
#include <vtkObjectBase.h>
#include <vtkDoubleArray.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataSetAttributes.h>
#include <vtkDataArray.h>
#include <string>
#include <vtkPoints.h>
#include <vtkUnstructuredGrid.h>
#include <vtkXMLUnstructuredGridReader.h>
#include <vtkXMLUnstructuredGridWriter.h>
#include <vtkCellType.h>
#include <vtkNew.h>
#include <vtkSmartPointer.h>

#define API __declspec(dllexport)

// BEGIN inlined: #include "rc2gd4_piece_pipeline.inc"
// RC2G-D4 Fix3: piece-aware pipeline source for existing distinct .vtu/.vtp files.
// Include in bridge.cpp OUTSIDE any existing extern "C" scope.
#include <vtkAlgorithm.h>
#include <vtkUnstructuredGridAlgorithm.h>
#include <vtkPolyDataAlgorithm.h>
#include <vtkXMLUnstructuredGridReader.h>
#include <vtkXMLPolyDataReader.h>
#include <vtkXMLPUnstructuredGridWriter.h>
#include <vtkXMLPPolyDataWriter.h>
#include <vtkStreamingDemandDrivenPipeline.h>
#include <vtkInformation.h>
#include <vtkInformationVector.h>
#include <vtkObjectFactory.h>
#include <vtkSmartPointer.h>
#include <vtkUnstructuredGrid.h>
#include <vtkPolyData.h>
#include <string>
#include <cstdio>

class ForVtkD4UGSource : public vtkUnstructuredGridAlgorithm {
public:
 static ForVtkD4UGSource* New();
 vtkTypeMacro(ForVtkD4UGSource,vtkUnstructuredGridAlgorithm);
 void SetPieceFiles(const char* a,const char* b) { this->Files[0]=a;this->Files[1]=b;this->Modified(); }
protected:
 ForVtkD4UGSource() { this->SetNumberOfInputPorts(0); }
 int RequestInformation(vtkInformation*,vtkInformationVector**,vtkInformationVector* ov) override {
  auto* info=ov->GetInformationObject(0);
  if(!info)return 0;
  info->Set(vtkAlgorithm::CAN_HANDLE_PIECE_REQUEST(),1);
  return 1;
 }
 int RequestData(vtkInformation*,vtkInformationVector**,vtkInformationVector* ov) override {
  auto* info=ov->GetInformationObject(0);
  int piece=info->Has(vtkStreamingDemandDrivenPipeline::UPDATE_PIECE_NUMBER()) ?
   info->Get(vtkStreamingDemandDrivenPipeline::UPDATE_PIECE_NUMBER()) : 0;
  if(piece<0||piece>1) {std::fprintf(stderr,"D4 UG unexpected piece %d\n",piece);return 0;}
  auto reader=vtkSmartPointer<vtkXMLUnstructuredGridReader>::New();
  reader->SetFileName(this->Files[piece].c_str());reader->Update();
  auto* out=vtkUnstructuredGrid::GetData(ov,0);
  if(!reader->GetOutput()||!out)return 0;
  out->ShallowCopy(reader->GetOutput());
  std::fprintf(stderr,"D4 UG piece=%d points=%lld cells=%lld\n",piece,
   static_cast<long long>(out->GetNumberOfPoints()),static_cast<long long>(out->GetNumberOfCells()));
  return 1;
 }
private:
 std::string Files[2];
 ForVtkD4UGSource(const ForVtkD4UGSource&)=delete;
 void operator=(const ForVtkD4UGSource&)=delete;
};
vtkStandardNewMacro(ForVtkD4UGSource);

class ForVtkD4PDSource : public vtkPolyDataAlgorithm {
public:
 static ForVtkD4PDSource* New();
 vtkTypeMacro(ForVtkD4PDSource,vtkPolyDataAlgorithm);
 void SetPieceFiles(const char* a,const char* b) {this->Files[0]=a;this->Files[1]=b;this->Modified();}
protected:
 ForVtkD4PDSource() { this->SetNumberOfInputPorts(0); }
 int RequestInformation(vtkInformation*,vtkInformationVector**,vtkInformationVector* ov) override {
  auto* info=ov->GetInformationObject(0);
  if(!info)return 0;
  info->Set(vtkAlgorithm::CAN_HANDLE_PIECE_REQUEST(),1);
  return 1;
 }
 int RequestData(vtkInformation*,vtkInformationVector**,vtkInformationVector* ov) override {
  auto* info=ov->GetInformationObject(0);
  int piece=info->Has(vtkStreamingDemandDrivenPipeline::UPDATE_PIECE_NUMBER()) ?
   info->Get(vtkStreamingDemandDrivenPipeline::UPDATE_PIECE_NUMBER()) : 0;
  if(piece<0||piece>1){std::fprintf(stderr,"D4 PD unexpected piece %d\n",piece);return 0;}
  auto reader=vtkSmartPointer<vtkXMLPolyDataReader>::New();
  reader->SetFileName(this->Files[piece].c_str());reader->Update();
  auto* out=vtkPolyData::GetData(ov,0);
  if(!reader->GetOutput()||!out)return 0;
  out->ShallowCopy(reader->GetOutput());
  std::fprintf(stderr,"D4 PD piece=%d points=%lld cells=%lld\n",piece,
   static_cast<long long>(out->GetNumberOfPoints()),static_cast<long long>(out->GetNumberOfCells()));
  return 1;
 }
private:
 std::string Files[2];
 ForVtkD4PDSource(const ForVtkD4PDSource&)=delete;
 void operator=(const ForVtkD4PDSource&)=delete;
};
vtkStandardNewMacro(ForVtkD4PDSource);

extern "C" __declspec(dllexport) void fv_pw_piece_files(void* p,int k,const char* a,const char* b) {
 if(!p||!a||!b)return;
 if(k==1) {
  auto source=vtkSmartPointer<ForVtkD4UGSource>::New();
  source->SetPieceFiles(a,b);
  static_cast<vtkXMLPUnstructuredGridWriter*>(p)->SetInputConnection(source->GetOutputPort());
 } else if(k==2) {
  auto source=vtkSmartPointer<ForVtkD4PDSource>::New();
  source->SetPieceFiles(a,b);
  static_cast<vtkXMLPPolyDataWriter*>(p)->SetInputConnection(source->GetOutputPort());
 }
}
// END inlined: src/rc2gd4_piece_pipeline.inc
