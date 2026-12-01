// ForVtk-specific visual-options convenience bridge; not native VTK API.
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
extern "C" int ForVtk_render_structured_contour_visual(const char* path,int fmt,int display,int color_assoc,int color_index,int contour_on,int contour_assoc,int contour_index,const double* levels,int nlevels,int show_gui,int contour_visible,int scalarbar_visible,const double* rgb,double line_width,long long* contour_points,long long* contour_cells) noexcept {
 if(contour_points)*contour_points=0;if(contour_cells)*contour_cells=0;
 if(!path||!*path||!contour_points||!contour_cells||fmt<1||fmt>3||display<1||display>6||color_assoc<0||color_assoc>2||(color_assoc && color_index<0)||(contour_on!=0&&contour_on!=1)||(show_gui!=0&&show_gui!=1))return 0;
 if(contour_on && ((contour_assoc!=1&&contour_assoc!=2)||contour_index<0||!levels||nlevels<1||nlevels>32))return 0;
  if((contour_visible!=0&&contour_visible!=1)||(scalarbar_visible!=0&&scalarbar_visible!=1)||!rgb||!std::isfinite(line_width)||line_width<=0.0||line_width>30.0)return 0;
  for(int i=0;i<3;++i)if(!std::isfinite(rgb[i])||rgb[i]<0.0||rgb[i]>1.0)return 0;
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
  if(display==3){
   vtkProperty* geometryProperty=geometryActor->GetProperty();
   geometryProperty->SetRepresentationToSurface();
   geometryProperty->EdgeVisibilityOn();
   geometryProperty->SetEdgeColor(0.18,0.18,0.18);
   geometryProperty->SetLineWidth(1.0);
   std::puts("STAGE9 FIX4 geometry_edges=on edge_rgb=0.18,0.18,0.18 edge_width=1");
  }
  // STAGE10_FIX3_CONTOUR_VIEW: ForVtk-only display convenience, not a native VTK API.
  // 4: hide opaque geometry, 5: translucent geometry, 6: contour wireframe.
  if(display==4 || display==6)geometryActor->SetVisibility(false);
  if(display==5){
   geometryActor->GetProperty()->SetRepresentationToSurface();
   geometryActor->GetProperty()->SetOpacity(0.18);
   geometryActor->GetProperty()->EdgeVisibilityOff();
  }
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
   contourActor->SetMapper(contourMapper);contourActor->GetProperty()->SetLineWidth(line_width);
   contourActor->GetProperty()->SetColor(rgb[0],rgb[1],rgb[2]);
   // STAGE10_FIX3_CONTOUR_VIEW: 3D vtkContourFilter outputs isosurfaces, not lines.
   contourActor->GetProperty()->SetRepresentationToSurface();
   if(display==6)contourActor->GetProperty()->SetRepresentationToWireframe();
   std::printf("STAGE10 CONTOUR_VIEW mode=%d output_polys=%lld output_lines=%lld geometry_visible=%d\n",display,
    static_cast<long long>(output->GetNumberOfPolys()),static_cast<long long>(output->GetNumberOfLines()),
    geometryActor->GetVisibility());
   std::printf("MULTICONTOUR association=%d index=%d name=%s levels=%d points=%lld cells=%lld\n",contour_assoc,contour_index,arr->GetName(),nlevels,*contour_points,*contour_cells);
    for(int i=0;i<nlevels;++i)std::printf("  contour_level[%d]=%.17g\n",i,levels[i]);
  }
  std::printf("VISUAL contour_visible=%d scalarbar_visible=%d rgb=%.3f,%.3f,%.3f width=%.3f\n",contour_visible,scalarbar_visible,rgb[0],rgb[1],rgb[2],line_width);
  std::printf("UNIFIED format=%d display=%d geometry_points=%lld geometry_cells=%lld contour_on=%d\n",fmt,display,static_cast<long long>(data->GetNumberOfPoints()),static_cast<long long>(data->GetNumberOfCells()),contour_on);std::fflush(stdout);
  if(show_gui){
   vtkNew<vtkRenderer> renderer;renderer->AddActor(geometryActor);
   if(color_assoc && scalarbar_visible)renderer->AddViewProp(bar);
   if(contour_on && contour_visible)renderer->AddActor(contourActor);
   renderer->SetBackground(0.13,0.17,0.23);renderer->ResetCamera();
   vtkNew<vtkRenderWindow> window;window->AddRenderer(renderer);window->SetSize(900,650);window->SetWindowName("ForVtk RC3-D20O contour visual options viewer");
   vtkNew<vtkRenderWindowInteractor> interactor;interactor->SetRenderWindow(window);
   // ForVtk-specific GUI startup: follow the verified Stage6 VTK sequence.
   // Avoid treating GetGenericWindowId()==nullptr as proof of a missing window.
   std::printf("RC3-D20O STAGE9 WINDOW CLASS %s\n",window->GetClassName());
    // ForVtk-specific: refuse GUI PASS when native OpenGL window factory is unavailable.
    if(!window->IsA("vtkWin32OpenGLRenderWindow")) {
     std::puts("RC3-D20O STAGE9 GUI FAIL: native Win32 OpenGL window not created");
     std::fflush(stdout);
     return 0;
    }
   std::printf("RC3-D20O STAGE9 INTERACTOR CLASS %s\n",interactor->GetClassName());
   std::fflush(stdout);
   window->Render();
   interactor->Initialize();
   std::puts("RC3-D20O STAGE9 ENTERING INTERACTOR; check window visually");
   std::fflush(stdout);
   interactor->Start();
   std::puts("RC3-D20O STAGE9 INTERACTOR RETURNED; verify window appeared before marking GUI PASS");
   std::fflush(stdout);
   return 1;
  }
  return 1;
 }catch(...){return 0;}
}


// STAGE11_AUTO_LEVELS: ForVtk-specific metadata helper, not a native VTK API.
// Enumerate scalar arrays with original 0-based indices; report numeric ranges.
extern "C" int ForVtk_structured_scalar_metadata(const char* path,int fmt,int assoc,int index,
 double* lo,double* hi) noexcept {
 if(!path||!*path||fmt<1||fmt>3||assoc<1||assoc>2||index<0||!lo||!hi)return 0;
 try {
  vtkSmartPointer<vtkDataSet> data;
  switch(fmt){
   case 1:{vtkNew<vtkXMLImageDataReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 2:{vtkNew<vtkXMLRectilinearGridReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 3:{vtkNew<vtkXMLStructuredGridReader> r;if(!r->CanReadFile(path))return 0;r->SetFileName(path);r->Update();data=r->GetOutput();break;}
  }
  if(!data||data->GetNumberOfPoints()==0)return 0;
  std::printf("STAGE11 DATASET points=%lld cells=%lld\n",(long long)data->GetNumberOfPoints(),(long long)data->GetNumberOfCells());
  for(int a=1;a<=2;++a){
   vtkDataSetAttributes* attrs=a==1?static_cast<vtkDataSetAttributes*>(data->GetPointData()):static_cast<vtkDataSetAttributes*>(data->GetCellData());
   std::printf("STAGE11 %s arrays=%d\n",a==1?"PointData":"CellData",attrs?attrs->GetNumberOfArrays():0);
   if(!attrs)continue;
   for(int i=0;i<attrs->GetNumberOfArrays();++i){
    vtkDataArray* arr=attrs->GetArray(i);
    if(!arr){std::printf("  [%d] non-numeric array (not selectable)\n",i);continue;}
    std::printf("  [%d] name=%s components=%d tuples=%lld",i,arr->GetName()?arr->GetName():"(unnamed)",arr->GetNumberOfComponents(),(long long)arr->GetNumberOfTuples());
    if(arr->GetNumberOfComponents()==1 && arr->GetNumberOfTuples()>0){double range[2];arr->GetRange(range,0);std::printf(" range=%.17g..%.17g",range[0],range[1]);}
    std::puts("");
   }
  }
  vtkDataArray* arr=selected_array(data,assoc,index);
  if(!arr){std::puts("STAGE11 INVALID SCALAR SELECTION");return 0;}
  double range[2];arr->GetRange(range,0);
  if(!(range[1]>range[0])){std::puts("STAGE11 CONSTANT SCALAR RANGE; contour unavailable");return 0;}
  *lo=range[0];*hi=range[1];
  std::printf("STAGE11 SELECTED association=%d index=%d name=%s range=%.17g..%.17g\n",assoc,index,arr->GetName(),*lo,*hi);
  std::fflush(stdout);
  return 1;
 }catch(...){return 0;}
}
