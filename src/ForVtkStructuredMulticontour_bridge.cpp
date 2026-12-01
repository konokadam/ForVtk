// Stage8 independent ForVtk-specific multi-contour bridge.
// ForVtk-specific convenience bridge (not a native VTK API): unified structured visualization.
#include <vtkDataSet.h>
#include <vtkDataObject.h>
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
#include <vtkDataSetMapper.h>
#include <vtkLookupTable.h>
#include <vtkScalarBarActor.h>
#include <vtkActor.h>
#include <vtkRenderer.h>
#include <vtkRenderWindow.h>
#include <vtkRenderWindowInteractor.h>
#include <vtkProperty.h>
#if defined(_WIN32)
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#endif
#include <cmath>
#include <cstdio>

static vtkDataArray* selected_array(vtkDataSet* data,int assoc,int index){
 if(!data || (assoc!=1 && assoc!=2) || index<0)return nullptr;
 vtkDataSetAttributes* attrs=assoc==1?static_cast<vtkDataSetAttributes*>(data->GetPointData()):static_cast<vtkDataSetAttributes*>(data->GetCellData());
 if(!attrs||index>=attrs->GetNumberOfArrays())return nullptr;
 vtkDataArray* arr=attrs->GetArray(index);
 if(!arr||!arr->GetName()||!*arr->GetName()||arr->GetNumberOfComponents()!=1||arr->GetNumberOfTuples()==0)return nullptr;
 double range[2];arr->GetRange(range,0);
 if(!std::isfinite(range[0])||!std::isfinite(range[1]))return nullptr;
 return arr;
}
extern "C" int ForVtk_render_structured_multicontour(const char* path,int fmt,int display,int color_assoc,int color_index,int contour_on,int contour_assoc,int contour_index,const double* levels,int nlevels,int show_gui,long long* contour_points,long long* contour_cells) noexcept {
 if(contour_points)*contour_points=0;if(contour_cells)*contour_cells=0;
 if(!path||!*path||!contour_points||!contour_cells||fmt<1||fmt>3||display<1||display>3||color_assoc<0||color_assoc>2||(color_assoc && color_index<0)||(contour_on!=0&&contour_on!=1)||(show_gui!=0&&show_gui!=1))return 0;
 if(contour_on && ((contour_assoc!=1&&contour_assoc!=2)||contour_index<0||!levels||nlevels<1||nlevels>32))return 0;
  if(contour_on){for(int i=0;i<nlevels;++i)if(!std::isfinite(levels[i]))return 0;}
 try {
  vtkSmartPointer<vtkDataSet> data;
  switch(fmt){
   case 1:{vtkNew<vtkXMLImageDataReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 2:{vtkNew<vtkXMLRectilinearGridReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 3:{vtkNew<vtkXMLStructuredGridReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
  }
  if(!data||data->GetNumberOfPoints()==0)return 0;
  vtkNew<vtkDataSetMapper> geometryMapper;geometryMapper->SetInputData(data);geometryMapper->ScalarVisibilityOff();
  vtkNew<vtkLookupTable> lut;
  vtkNew<vtkScalarBarActor> bar;
  if(color_assoc){
   vtkDataArray* arr=selected_array(data,color_assoc,color_index);if(!arr)return 0;
   double range[2];arr->GetRange(range,0);lut->SetRange(range);lut->Build();
   geometryMapper->SetLookupTable(lut);geometryMapper->SetScalarRange(range);
   geometryMapper->SetScalarMode(color_assoc==1?VTK_SCALAR_MODE_USE_POINT_FIELD_DATA:VTK_SCALAR_MODE_USE_CELL_FIELD_DATA);
   geometryMapper->SelectColorArray(arr->GetName());geometryMapper->ScalarVisibilityOn();
   bar->SetLookupTable(lut);bar->SetTitle(arr->GetName());
   std::printf("COLOR association=%d index=%d name=%s range=%.17g..%.17g\n",color_assoc,color_index,arr->GetName(),range[0],range[1]);
  }
  vtkNew<vtkActor> geometryActor;geometryActor->SetMapper(geometryMapper);
  if(display==2)geometryActor->GetProperty()->SetRepresentationToWireframe();
  if(display==3)geometryActor->GetProperty()->EdgeVisibilityOn();
  vtkNew<vtkCellDataToPointData> conversion;
  vtkNew<vtkContourFilter> contour;
  vtkNew<vtkPolyDataMapper> contourMapper;
  vtkNew<vtkActor> contourActor;
  if(contour_on){
   vtkDataArray* arr=selected_array(data,contour_assoc,contour_index);if(!arr)return 0;
   vtkDataSet* input=data;
   if(contour_assoc==2){conversion->SetInputData(data);conversion->PassCellDataOn();conversion->Update();input=vtkDataSet::SafeDownCast(conversion->GetOutput());if(!input)return 0;}
   contour->SetInputData(input);
   contour->SetInputArrayToProcess(0,0,0,vtkDataObject::FIELD_ASSOCIATION_POINTS,arr->GetName());
   contour->SetNumberOfContours(nlevels);
    for(int i=0;i<nlevels;++i)contour->SetValue(i,levels[i]);
    contour->Update();
   vtkPolyData* output=contour->GetOutput();if(!output)return 0;
   *contour_points=static_cast<long long>(output->GetNumberOfPoints());
   *contour_cells=static_cast<long long>(output->GetNumberOfCells());
   contourMapper->SetInputConnection(contour->GetOutputPort());contourMapper->ScalarVisibilityOff();
   contourActor->SetMapper(contourMapper);contourActor->GetProperty()->SetLineWidth(5.0);
   contourActor->GetProperty()->SetColor(1.0,0.95,0.12);
   std::printf("MULTICONTOUR association=%d index=%d name=%s levels=%d points=%lld cells=%lld\n",contour_assoc,contour_index,arr->GetName(),nlevels,*contour_points,*contour_cells);
    for(int i=0;i<nlevels;++i)std::printf("  contour_level[%d]=%.17g\n",i,levels[i]);
  }
  std::printf("UNIFIED format=%d display=%d geometry_points=%lld geometry_cells=%lld contour_on=%d\n",fmt,display,static_cast<long long>(data->GetNumberOfPoints()),static_cast<long long>(data->GetNumberOfCells()),contour_on);std::fflush(stdout);
  if(show_gui){
   vtkNew<vtkRenderer> renderer;renderer->AddActor(geometryActor);
   if(color_assoc)renderer->AddViewProp(bar);
   if(contour_on)renderer->AddActor(contourActor);
   renderer->SetBackground(0.13,0.17,0.23);renderer->ResetCamera();
   vtkNew<vtkRenderWindow> window;window->AddRenderer(renderer);window->SetSize(900,650);window->SetWindowName("ForVtk RC3-D20O multi-contour viewer");
   vtkNew<vtkRenderWindowInteractor> interactor;interactor->SetRenderWindow(window);
   // ForVtk-specific GUI startup: follow the verified Stage6 VTK sequence.
   // Avoid treating GetGenericWindowId()==nullptr as proof of a missing window.
   std::printf("RC3-D20O STAGE8 WINDOW CLASS %s\n",window->GetClassName());
    // ForVtk-specific: refuse GUI PASS when native OpenGL window factory is unavailable.
    if(!window->IsA("vtkWin32OpenGLRenderWindow")) {
     std::puts("RC3-D20O STAGE8 GUI FAIL: native Win32 OpenGL window not created");
     std::fflush(stdout);
     return 0;
    }
   std::printf("RC3-D20O STAGE8 INTERACTOR CLASS %s\n",interactor->GetClassName());
   std::fflush(stdout);
   window->Render();
   interactor->Initialize();
   std::puts("RC3-D20O STAGE8 ENTERING INTERACTOR; check window visually");
   std::fflush(stdout);
   interactor->Start();
   std::puts("RC3-D20O STAGE8 INTERACTOR RETURNED; verify window appeared before marking GUI PASS");
   std::fflush(stdout);
   return 1;
  }
  return 1;
 }catch(...){return 0;}
}
