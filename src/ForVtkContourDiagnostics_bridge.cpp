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


// isolated native diagnostic contour pipeline.
#include <vtkPolyData.h>
#include <vtkPointData.h>
#include <vtkCellDataToPointData.h>
#include <vtkContourFilter.h>
#include <vtkDataArray.h>
#include <cstdio>
extern "C" __declspec(dllexport) void* ForVtkContourDiagnostics_ContourPolyData(void* input,const char* name,double level,int association) {
 auto* mesh=static_cast<vtkPolyData*>(input);
 if(!mesh || !name) return nullptr;
 vtkPolyData* source=mesh;
 vtkCellDataToPointData* convert=nullptr;
 if(association==1) {
   convert=vtkCellDataToPointData::New(); convert->SetInputData(mesh); convert->Update();
   source=vtkPolyData::SafeDownCast(convert->GetOutput());
 }
 if(!source) { if(convert)convert->Delete(); return nullptr; }
 auto* pd=source->GetPointData();
 auto* arr=pd?pd->GetArray(name):nullptr;
 std::fprintf(stderr,"Contour diagnostic INPUT: points=%lld cells=%lld association=%d array=%s present=%d\n",
   static_cast<long long>(source->GetNumberOfPoints()),static_cast<long long>(source->GetNumberOfCells()),association,name,arr?1:0);
 if(arr) {double r[2];arr->GetRange(r);std::fprintf(stderr,"Contour diagnostic ARRAY: tuples=%lld range=[%.9g,%.9g]\n",static_cast<long long>(arr->GetNumberOfTuples()),r[0],r[1]); pd->SetActiveScalars(name);}
 auto* filter=vtkContourFilter::New();filter->SetInputData(source);filter->SetValue(0,level);
 filter->SetInputArrayToProcess(0,0,0,vtkDataObject::FIELD_ASSOCIATION_POINTS,name);
 filter->Update();
 auto* output=vtkPolyData::SafeDownCast(filter->GetOutput());
 std::fprintf(stderr,"Contour diagnostic OUTPUT: points=%lld cells=%lld\n",output?static_cast<long long>(output->GetNumberOfPoints()):0LL,output?static_cast<long long>(output->GetNumberOfCells()):0LL);
 if(output) output->Register(nullptr);
 filter->Delete();if(convert)convert->Delete();return output;
}

// VTK native contour for both vtkUnstructuredGrid and vtkPolyData.
// ForVtk-specific convenience bridge (not a native VTK API).
#include <vtkDataSet.h>
#include <vtkDataObject.h>
#include <vtkPolyData.h>
#include <vtkPointData.h>
#include <vtkCellDataToPointData.h>
#include <vtkContourFilter.h>
#include <vtkDataArray.h>
#include <cstdio>
extern "C" __declspec(dllexport) void* ForVtkContourDiagnostics_ContourDataSet(void* input,const char* name,double level,int association) {
 auto* mesh=static_cast<vtkDataSet*>(input);
 if(!mesh || !name || (association!=0 && association!=1)) return nullptr;
 vtkDataSet* source=mesh;
 vtkCellDataToPointData* convert=nullptr;
 if(association==1) {
   convert=vtkCellDataToPointData::New();convert->SetInputData(mesh);convert->Update();
   source=vtkDataSet::SafeDownCast(convert->GetOutput());
 }
 if(!source) {if(convert) convert->Delete();return nullptr;}
 auto* pd=source->GetPointData();
 auto* arr=pd?pd->GetArray(name):nullptr;
 std::fprintf(stderr,"D20B INPUT: points=%lld cells=%lld association=%d array=%s present=%d\n",
   static_cast<long long>(source->GetNumberOfPoints()),static_cast<long long>(source->GetNumberOfCells()),association,name,arr?1:0);
 if(!arr || arr->GetNumberOfComponents()!=1) {if(convert) convert->Delete();return nullptr;}
 pd->SetActiveScalars(name);
 auto* filter=vtkContourFilter::New();filter->SetInputData(source);filter->SetValue(0,level);
 filter->SetInputArrayToProcess(0,0,0,vtkDataObject::FIELD_ASSOCIATION_POINTS,name);
 filter->Update();
 auto* output=vtkPolyData::SafeDownCast(filter->GetOutput());
 std::fprintf(stderr,"D20B OUTPUT: points=%lld cells=%lld\n",output?static_cast<long long>(output->GetNumberOfPoints()):0LL,output?static_cast<long long>(output->GetNumberOfCells()):0LL);
 if(output) output->Register(nullptr);
 filter->Delete();if(convert)convert->Delete();return output;
}
