// ForVtk-specific convenience bridge; vtkContourFilter and vtkCellDataToPointData are native VTK APIs.
#include <vtkDataSet.h>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkXMLImageDataReader.h>
#include <vtkXMLRectilinearGridReader.h>
#include <vtkXMLStructuredGridReader.h>
#include <vtkSmartPointer.h>
#include <vtkNew.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataArray.h>
#include <vtkDataSetAttributes.h>
#include <vtkCellDataToPointData.h>
#include <vtkContourFilter.h>
#include <vtkPolyData.h>
#include <vtkPolyDataMapper.h>
#include <vtkActor.h>
#include <vtkRenderer.h>
#include <vtkRenderWindow.h>
#include <vtkRenderWindowInteractor.h>
#include <vtkProperty.h>
#include <cmath>
#include <cstdio>
extern "C" int ForVtk_render_structured_contour(const char* path,int fmt,int association,int index,double level,int show_gui,long long* points,long long* cells) noexcept {
 if(points)*points=0; if(cells)*cells=0;
 if(!path||!points||!cells||index<0||(association!=1&&association!=2)||!std::isfinite(level)||(show_gui!=0&&show_gui!=1))return 0;
 try {
  vtkSmartPointer<vtkDataSet> data;
  switch(fmt){
   case 1:{vtkNew<vtkXMLImageDataReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 2:{vtkNew<vtkXMLRectilinearGridReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 3:{vtkNew<vtkXMLStructuredGridReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   default:return 0;
  }
  if(!data||data->GetNumberOfPoints()==0)return 0;
  vtkDataSetAttributes* attrs=association==1?static_cast<vtkDataSetAttributes*>(data->GetPointData()):static_cast<vtkDataSetAttributes*>(data->GetCellData());
  if(!attrs||index>=attrs->GetNumberOfArrays())return 0;
  vtkDataArray* arr=attrs->GetArray(index);
  if(!arr||!arr->GetName()||!*arr->GetName()||arr->GetNumberOfComponents()!=1||arr->GetNumberOfTuples()==0)return 0;
  vtkNew<vtkCellDataToPointData> conversion;
  vtkDataSet* contourInput=data;
  if(association==2){conversion->SetInputData(data);conversion->PassCellDataOn();conversion->Update();contourInput=vtkDataSet::SafeDownCast(conversion->GetOutput());if(!contourInput)return 0;}
  vtkNew<vtkContourFilter> contour;
  contour->SetInputData(contourInput);
  contour->SetInputArrayToProcess(0,0,0,vtkDataObject::FIELD_ASSOCIATION_POINTS,arr->GetName());
  contour->SetValue(0,level);
  contour->Update();
  vtkPolyData* output=contour->GetOutput();if(!output)return 0;
  *points=static_cast<long long>(output->GetNumberOfPoints());*cells=static_cast<long long>(output->GetNumberOfCells());
  std::printf("CONTOUR format=%d association=%d array=%s level=%.17g points=%lld cells=%lld\n",fmt,association,arr->GetName(),level,*points,*cells);std::fflush(stdout);
  if(show_gui){
   vtkNew<vtkPolyDataMapper> mapper;mapper->SetInputConnection(contour->GetOutputPort());mapper->ScalarVisibilityOff();
   vtkNew<vtkActor> actor;actor->SetMapper(mapper);actor->GetProperty()->SetLineWidth(4.0);
   vtkNew<vtkRenderer> renderer;renderer->AddActor(actor);renderer->SetBackground(0.13,0.17,0.23);renderer->ResetCamera();
   vtkNew<vtkRenderWindow> window;window->AddRenderer(renderer);window->SetSize(850,620);window->SetWindowName("ForVtk RC3-D20O structured contour");
   vtkNew<vtkRenderWindowInteractor> interactor;interactor->SetRenderWindow(window);
   std::puts("RC3-D20O STAGE6 GUI READY; close window to finish");std::fflush(stdout);
   window->Render();interactor->Initialize();interactor->Start();
  }
  return 1;
 }catch(...){return 0;}
}
