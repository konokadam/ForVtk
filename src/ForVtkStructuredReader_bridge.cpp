#include <vtkDataSet.h>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkDataSetAttributes.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkXMLImageDataReader.h>
#include <vtkXMLRectilinearGridReader.h>
#include <vtkXMLStructuredGridReader.h>
#include <vtkSmartPointer.h>
#include <vtkNew.h>
#include <cstring>
#include <limits>

extern "C" int ForVtk_probe_structured_file(const char* path, int format,
    long long* points, long long* cells, int* point_arrays, int* cell_arrays) noexcept {
  if (!path || !points || !cells || !point_arrays || !cell_arrays) return 0;
  *points = *cells = 0; *point_arrays = *cell_arrays = 0;
  try {
    vtkSmartPointer<vtkDataSet> data;
    switch (format) {
      case 1: {
        vtkNew<vtkXMLImageDataReader> r;
        if (!r->CanReadFile(path)) return 0;
        r->SetFileName(path); r->Update(); data = r->GetOutput(); break;
      }
      case 2: {
        vtkNew<vtkXMLRectilinearGridReader> r;
        if (!r->CanReadFile(path)) return 0;
        r->SetFileName(path); r->Update(); data = r->GetOutput(); break;
      }
      case 3: {
        vtkNew<vtkXMLStructuredGridReader> r;
        if (!r->CanReadFile(path)) return 0;
        r->SetFileName(path); r->Update(); data = r->GetOutput(); break;
      }
      default: return 0;
    }
    if (!data) return 0;
    *points = static_cast<long long>(data->GetNumberOfPoints());
    *cells = static_cast<long long>(data->GetNumberOfCells());
    *point_arrays = data->GetPointData()->GetNumberOfArrays();
    *cell_arrays = data->GetCellData()->GetNumberOfArrays();
    return (*points > 0) ? 1 : 0;
  } catch (...) { return 0; }
}
