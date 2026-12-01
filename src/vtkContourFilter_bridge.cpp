#include <vtkContourFilter.h>
#include <vtkUnstructuredGrid.h>
#include <vtkPolyData.h>
#include <vtkDataObject.h>

#define API __declspec(dllexport)
#include <vtkContourFilter.h>
#include <vtkUnstructuredGrid.h>
#include <vtkPolyData.h>
extern "C" {
API void* vtkContourFilter_New(){return vtkContourFilter::New();}
API void vtkContourFilter_SetInputData_UnstructuredGrid(void* p,void* d){
    if(p && d) static_cast<vtkContourFilter*>(p)->SetInputData(static_cast<vtkUnstructuredGrid*>(d));
}
API void vtkContourFilter_SetValue(void* p,int i,double v){
    if(p && i>=0) static_cast<vtkContourFilter*>(p)->SetValue(i,v);
}
API void vtkContourFilter_GenerateValues(void* p,int n,double lo,double hi){
    if(p && n>0) static_cast<vtkContourFilter*>(p)->GenerateValues(n,lo,hi);
}
// ForVtk C interoperability bridge for the native vtkAlgorithm method.
API void vtkContourFilter_SetInputArrayToProcess(void* p, int array_index, int port,
                                                int connection, int association, const char* name){
    if (!p || !name || !*name || array_index < 0 || port < 0 || connection < 0) return;
    static_cast<vtkContourFilter*>(p)->SetInputArrayToProcess(
        array_index, port, connection, association, name);
}
API void vtkContourFilter_Update(void* p){
    if(p) static_cast<vtkContourFilter*>(p)->Update();
}
API void* vtkContourFilter_GetOutput(void* p){
    if(!p)return nullptr;
    auto* out=static_cast<vtkContourFilter*>(p)->GetOutput();
    if(out)out->Register(nullptr);
    return out;
}
}

// original VTK vtkContourFilter contour introspection.
extern "C" {
API int vtkContourFilter_GetNumberOfContours(void* p) {
    return p ? static_cast<vtkContourFilter*>(p)->GetNumberOfContours() : 0;
}
API double vtkContourFilter_GetValue(void* p,int i) {
    if (!p || i < 0) return 0.0;
    auto* c=static_cast<vtkContourFilter*>(p);
    return i < c->GetNumberOfContours() ? c->GetValue(i) : 0.0;
}
}

extern "C" {
__declspec(dllexport) void vtkContourFilter_SetInputData_PolyData(void* f,void* d) {
 if(f&&d) static_cast<vtkContourFilter*>(f)->SetInputData(static_cast<vtkPolyData*>(d));
}
}

extern "C" __declspec(dllexport) void vtkContourFilter_ForVtkSelectPointArray(void* f,const char* name) {
 if(!f || !name || !*name) return;
 static_cast<vtkContourFilter*>(f)->SetInputArrayToProcess(0,0,0,
   vtkDataObject::FIELD_ASSOCIATION_POINTS,name);
}
#undef API
