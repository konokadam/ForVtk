// Stage14K20DW: vtkPolyDataMapper bridge. The producer argument is a
// vtkContourFilter, and its output port is passed to SetInputConnection.
#include <vtkPolyDataMapper.h>
#include <vtkContourFilter.h>
#include <vtkPolyData.h>
#include <vtkLookupTable.h>

#if defined(_WIN32)
#define FORVTK_DW_API __declspec(dllexport)
#else
#define FORVTK_DW_API
#endif

extern "C" {
FORVTK_DW_API void* vtkPolyDataMapper_New() {
    return vtkPolyDataMapper::New();
}
FORVTK_DW_API void vtkPolyDataMapper_SetInputConnection(void* p, void* producer) {
    if (p && producer) {
        static_cast<vtkPolyDataMapper*>(p)->SetInputConnection(
            static_cast<vtkContourFilter*>(producer)->GetOutputPort());
    }
}
FORVTK_DW_API void vtkPolyDataMapper_SetInputData(void* p, void* data) {
    if (p && data) {
        static_cast<vtkPolyDataMapper*>(p)->SetInputData(static_cast<vtkPolyData*>(data));
    }
}
FORVTK_DW_API void vtkPolyDataMapper_SetScalarModeToUsePointFieldData(void* p) {
    if (p) static_cast<vtkPolyDataMapper*>(p)->SetScalarModeToUsePointFieldData();
}
FORVTK_DW_API void vtkPolyDataMapper_SelectColorArray(void* p, const char* name) {
    if (p && name) static_cast<vtkPolyDataMapper*>(p)->SelectColorArray(name);
}
FORVTK_DW_API void vtkPolyDataMapper_SetLookupTable(void* p, void* lut) {
    if (p && lut) static_cast<vtkPolyDataMapper*>(p)->SetLookupTable(static_cast<vtkLookupTable*>(lut));
}
}

// Native VTK mapper API extensions for independent color range control.
#include <vtkPolyDataMapper.h>
#if defined(_WIN32)
#define FORVTK_DZ_API __declspec(dllexport)
#else
#define FORVTK_DZ_API
#endif
extern "C" {
FORVTK_DZ_API void vtkPolyDataMapper_SetScalarRange(void* p, double lo, double hi) {
    if (p) static_cast<vtkPolyDataMapper*>(p)->SetScalarRange(lo, hi);
}
FORVTK_DZ_API void vtkPolyDataMapper_UseLookupTableScalarRangeOn(void* p) {
    if (p) static_cast<vtkPolyDataMapper*>(p)->UseLookupTableScalarRangeOn();
}
FORVTK_DZ_API void vtkPolyDataMapper_ScalarVisibilityOn(void* p) {
    if (p) static_cast<vtkPolyDataMapper*>(p)->ScalarVisibilityOn();
}
}
