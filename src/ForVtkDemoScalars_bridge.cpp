#include <vtkPoints.h>
#include <vtkDataSetMapper.h>
#include <vtkUnstructuredGrid.h>
#include <vtkPointData.h>
#include <vtkDoubleArray.h>
#include <vtkNew.h>
#include <cstring>
extern "C" {




// Demo-only helper; future stages will populate arrays using vtkDoubleArray public API.
__declspec(dllexport) int ForVtkDemoScalars_Apply(void* g) {
    if(!g) return 0;
    auto* grid=static_cast<vtkUnstructuredGrid*>(g);
    auto* points=grid->GetPoints();
    if(!points || points->GetNumberOfPoints()==0) return 0;
    vtkNew<vtkDoubleArray> temp, pressure;
    temp->SetName("temperature"); pressure->SetName("pressure");
    temp->SetNumberOfComponents(1); pressure->SetNumberOfComponents(1);
    for(vtkIdType i=0;i<points->GetNumberOfPoints();++i) {
        double xyz[3];points->GetPoint(i,xyz);
        temp->InsertNextValue(100.0+200.0*xyz[0]+50.0*xyz[1]);
        pressure->InsertNextValue(xyz[0]);
    }
    grid->GetPointData()->AddArray(temp);
    grid->GetPointData()->AddArray(pressure);
    return 1;
}
}
