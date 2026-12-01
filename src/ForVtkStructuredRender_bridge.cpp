// ForVtk-specific convenience bridge: structured geometry rendering, not native VTK API.
#include <vtkDataSet.h>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkXMLImageDataReader.h>
#include <vtkXMLRectilinearGridReader.h>
#include <vtkXMLStructuredGridReader.h>
#include <vtkSmartPointer.h>
#include <vtkNew.h>
#include <vtkDataSetMapper.h>
#include <vtkActor.h>
#include <vtkRenderer.h>
#include <vtkRenderWindow.h>
#include <vtkRenderWindowInteractor.h>
#include <vtkProperty.h>
#include <vtkCamera.h>
#include <vtkVersion.h>
#include <cstdio>
extern "C" int ForVtk_render_structured_geometry(const char* path, int fmt, int display) noexcept {
 if(!path || display<1 || display>3) return 0;
 try {
  vtkSmartPointer<vtkDataSet> data;
  switch(fmt) {
   case 1: {vtkNew<vtkXMLImageDataReader> r; if(!r->CanReadFile(path))return 0; r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 2: {vtkNew<vtkXMLRectilinearGridReader> r; if(!r->CanReadFile(path))return 0; r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 3: {vtkNew<vtkXMLStructuredGridReader> r; if(!r->CanReadFile(path))return 0; r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   default:return 0;
  }
  if(!data || data->GetNumberOfPoints()==0) return 0;
  vtkNew<vtkDataSetMapper> mapper; mapper->SetInputData(data); mapper->ScalarVisibilityOff();
  vtkNew<vtkActor> actor; actor->SetMapper(mapper);
  if(display==2) actor->GetProperty()->SetRepresentationToWireframe();
  if(display==3) actor->GetProperty()->EdgeVisibilityOn();
  vtkNew<vtkRenderer> renderer; renderer->AddActor(actor); renderer->SetBackground(0.13,0.17,0.23); renderer->ResetCamera();
  vtkNew<vtkRenderWindow> window; window->AddRenderer(renderer); window->SetSize(850,620); window->SetWindowName("ForVtk RC3-D20O structured geometry");
  vtkNew<vtkRenderWindowInteractor> interactor; interactor->SetRenderWindow(window);
  std::printf("RC3-D20O STAGE4 GUI READY points=%lld cells=%lld\n",static_cast<long long>(data->GetNumberOfPoints()),static_cast<long long>(data->GetNumberOfCells()));std::fflush(stdout);
  window->Render(); interactor->Initialize(); interactor->Start();
  return 1;
 } catch (...) {return 0;}
}
