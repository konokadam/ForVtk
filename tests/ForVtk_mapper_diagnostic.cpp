// ForVtk-specific diagnostic helper; not part of the native VTK public API.
#include <vtkPolyDataMapper.h>
#include <vtkContourFilter.h>
#include <vtkLookupTable.h>
#include <vtkAlgorithmOutput.h>
#include <vtkDataSet.h>
#include <cstring>
#if defined(_WIN32)
#define FORVTK_DX_API __declspec(dllexport)
#else
#define FORVTK_DX_API
#endif
extern "C" FORVTK_DX_API int ForVtkDX_InspectMapper(void* mapper_ptr, void* contour_ptr,
                                                        void* lut_ptr, const char* expected_name) {
    if (!mapper_ptr || !contour_ptr || !lut_ptr || !expected_name) return 1;
    auto* mapper = static_cast<vtkPolyDataMapper*>(mapper_ptr);
    auto* contour = static_cast<vtkContourFilter*>(contour_ptr);
    auto* lut = static_cast<vtkLookupTable*>(lut_ptr);
    if (mapper->GetInputConnection(0, 0) != contour->GetOutputPort()) return 2;
    if (mapper->GetScalarMode() != VTK_SCALAR_MODE_USE_POINT_FIELD_DATA) return 3;
    const char* selected = mapper->GetArrayName();
    if (!selected || std::strcmp(selected, expected_name) != 0) return 4;
    if (mapper->GetLookupTable() != lut) return 5;
    mapper->Update();
    auto* data = mapper->GetInput();
    if (!data || data->GetNumberOfCells() <= 0) return 6;
    return 0;
}
