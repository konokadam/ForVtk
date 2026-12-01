// ForVtk convenience bridge, not a native VTK API.
#include <vtkDataSet.h>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkXMLImageDataReader.h>
#include <vtkXMLRectilinearGridReader.h>
#include <vtkXMLStructuredGridReader.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataArray.h>
#include <vtkSmartPointer.h>
#include <vtkNew.h>
#include <cstring>
#include <cmath>
extern "C" int ForVtk_probe_structured_scalar(const char* path,int fmt,int association,int index,
 char* name,int name_capacity,double* minimum,double* maximum) noexcept {
 if (!path || !name || name_capacity<2 || !minimum || !maximum || index<0) return 0;
 name[0]='\0'; *minimum=0.; *maximum=0.;
 try {
  vtkSmartPointer<vtkDataSet> data;
  switch(fmt) {
   case 1: {vtkNew<vtkXMLImageDataReader> r; if(!r->CanReadFile(path))return 0; r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 2: {vtkNew<vtkXMLRectilinearGridReader> r; if(!r->CanReadFile(path))return 0; r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   case 3: {vtkNew<vtkXMLStructuredGridReader> r; if(!r->CanReadFile(path))return 0; r->SetFileName(path);r->Update();data=r->GetOutput();break;}
   default:return 0;
  }
  if(!data)return 0;
  vtkDataSetAttributes* attributes = association==1 ? static_cast<vtkDataSetAttributes*>(data->GetPointData()) :
      association==2 ? static_cast<vtkDataSetAttributes*>(data->GetCellData()) : nullptr;
  if(!attributes || index>=attributes->GetNumberOfArrays())return 0;
  vtkDataArray* array=attributes->GetArray(index);
  if(!array || array->GetNumberOfComponents()!=1 || array->GetNumberOfTuples()==0)return 0;
  const char* array_name=array->GetName(); if(!array_name || !*array_name)return 0;
  double range[2];array->GetRange(range,0);
  if(!std::isfinite(range[0]) || !std::isfinite(range[1]))return 0;
  if(std::strlen(array_name)>=static_cast<size_t>(name_capacity))return 0;
  std::memcpy(name,array_name,std::strlen(array_name)+1);
  *minimum=range[0];*maximum=range[1];return 1;
 } catch (...) {return 0;}
}
