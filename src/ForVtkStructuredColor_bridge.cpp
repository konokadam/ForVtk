// ForVtk-specific convenience bridge: structured coloring rendering, not native VTK API.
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
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataArray.h>
#include <vtkDataSetAttributes.h>
#include <vtkLookupTable.h>
#include <vtkScalarBarActor.h>
#include <cmath>
#include <cstring>
#include <vtkVersion.h>
#include <cstdio>
extern "C" int ForVtk_render_structured_color(const char* path, int fmt, int display, int association, int index) noexcept {
 if(!path || display<1 || display>3 || association<0 || association>2 || (association!=0 && index<0)) return 0;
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
  vtkNew<vtkLookupTable> lookup;
  vtkNew<vtkScalarBarActor> scalarBar;
  if(association!=0) {
   vtkDataSetAttributes* attributes = association==1 ? static_cast<vtkDataSetAttributes*>(data->GetPointData()) : static_cast<vtkDataSetAttributes*>(data->GetCellData());
   if(!attributes || index>=attributes->GetNumberOfArrays())return 0;
   vtkDataArray* array=attributes->GetArray(index);
   if(!array || !array->GetName() || !*array->GetName() || array->GetNumberOfComponents()!=1 || array->GetNumberOfTuples()==0)return 0;
   double range[2]; array->GetRange(range,0);
   if(!std::isfinite(range[0]) || !std::isfinite(range[1]))return 0;
   lookup->SetRange(range); lookup->Build();
   mapper->SetLookupTable(lookup); mapper->SetScalarRange(range);
   mapper->SetScalarMode(association==1 ? VTK_SCALAR_MODE_USE_POINT_FIELD_DATA : VTK_SCALAR_MODE_USE_CELL_FIELD_DATA);
   mapper->SelectColorArray(array->GetName()); mapper->ScalarVisibilityOn();
   scalarBar->SetLookupTable(lookup); scalarBar->SetTitle(array->GetName());
   std::printf("COLOR association=%d index=%d name=%s range=%.17g..%.17g\n",association,index,array->GetName(),range[0],range[1]);
  }
  vtkNew<vtkActor> actor; actor->SetMapper(mapper);
  if(display==2) actor->GetProperty()->SetRepresentationToWireframe();
  if(display==3) actor->GetProperty()->EdgeVisibilityOn();
  vtkNew<vtkRenderer> renderer; renderer->AddActor(actor); if(association!=0)renderer->AddViewProp(scalarBar); renderer->SetBackground(0.13,0.17,0.23); renderer->ResetCamera();
  vtkNew<vtkRenderWindow> window; window->AddRenderer(renderer); window->SetSize(850,620); window->SetWindowName("ForVtk RC3-D20O structured coloring");
  vtkNew<vtkRenderWindowInteractor> interactor; interactor->SetRenderWindow(window);
  std::printf("RC3-D20O STAGE5 GUI READY points=%lld cells=%lld\n",static_cast<long long>(data->GetNumberOfPoints()),static_cast<long long>(data->GetNumberOfCells()));std::fflush(stdout);
  window->Render(); interactor->Initialize(); interactor->Start();
  return 1;
 } catch (...) {return 0;}
}
