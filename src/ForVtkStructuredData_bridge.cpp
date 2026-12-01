#include <cstdio>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkDataSet.h>
#include <vtkObjectBase.h>
#include <vtkPoints.h>
#include <vtkNew.h>
#include <vtkPointData.h>
#include <vtkCellData.h>

// Internal dispatch for the existing structured dataset ABI.
namespace {
vtkDataSet* ds(void* p,int k){
 if(!p)return nullptr;
 switch(k){case 1:return static_cast<vtkImageData*>(p);case 2:return static_cast<vtkRectilinearGrid*>(p);case 3:return static_cast<vtkStructuredGrid*>(p);default:return nullptr;}
}
}

extern "C" {
#define API __declspec(dllexport)
API void* fv_struct_new(int k){switch(k){case 1:return vtkImageData::New();case 2:return vtkRectilinearGrid::New();case 3:return vtkStructuredGrid::New();default:return nullptr;}}
API void fv_struct_dimensions(void* p,int k,const int* d){if(!p||!d)return;switch(k){case 1:static_cast<vtkImageData*>(p)->SetDimensions(d[0],d[1],d[2]);break;case 2:static_cast<vtkRectilinearGrid*>(p)->SetDimensions(d[0],d[1],d[2]);break;case 3:static_cast<vtkStructuredGrid*>(p)->SetDimensions(d[0],d[1],d[2]);break;}}
// Original VTK GetDimensions (not a ForVtk helper).
API int fv_struct_get_dimensions(void* p,int k,int* d){
    if(!p||!d)return 0;
    switch(k){
    case 1:static_cast<vtkImageData*>(p)->GetDimensions(d);return 1;
    case 2:{auto* g=vtkRectilinearGrid::SafeDownCast(static_cast<vtkObjectBase*>(p));if(!g){std::fprintf(stderr,"FIX8G32U_NATIVE_RG_TYPE_MISMATCH\n");return 0;}g->GetDimensions(d);int e[6];g->GetExtent(e);std::fprintf(stderr,"FIX8G32U_NATIVE_RG_DIMS %d %d %d EXTENT %d %d %d %d %d %d POINTS %lld CELLS %lld\n",d[0],d[1],d[2],e[0],e[1],e[2],e[3],e[4],e[5],static_cast<long long>(g->GetNumberOfPoints()),static_cast<long long>(g->GetNumberOfCells()));std::fflush(stderr);return 1;}
    case 3:static_cast<vtkStructuredGrid*>(p)->GetDimensions(d);return 1;
    default:return 0;
    }
}
API void fv_struct_origin(void* p,int k,const double* x){if(p&&k==1&&x)static_cast<vtkImageData*>(p)->SetOrigin(x);}
API void fv_struct_spacing(void* p,int k,const double* x){if(p&&k==1&&x)static_cast<vtkImageData*>(p)->SetSpacing(x);}
API void fv_struct_setpoints(void* p, int k, void* q)
{
    if (!p || k != 3 || !q)
        return;

    auto* source = static_cast<vtkPoints*>(q);

    vtkNew<vtkPoints> copy;
    copy->SetDataTypeToDouble();
    copy->SetNumberOfPoints(source->GetNumberOfPoints());

    for (vtkIdType i = 0; i < source->GetNumberOfPoints(); ++i)
    {
        double xyz[3];
        source->GetPoint(i, xyz);
        copy->SetPoint(i, xyz);
    }

    static_cast<vtkStructuredGrid*>(p)->SetPoints(copy);
}
API void* fv_struct_getpoints(void* p, int k)
{
    if (!p || k != 3)
        return nullptr;

    auto* grid = static_cast<vtkStructuredGrid*>(p);
    auto* source = grid->GetPoints();

    if (!source)
        return nullptr;

    auto* copy = vtkPoints::New();

    // Kaynak koordinatların veri tipini koru.
    copy->SetDataType(source->GetDataType());

    // Koordinatları kaynak hassasiyetinde kopyala.
    copy->SetNumberOfPoints(source->GetNumberOfPoints());

    for (vtkIdType i = 0; i < source->GetNumberOfPoints(); ++i)
    {
        double xyz[3];
        source->GetPoint(i, xyz);
        copy->SetPoint(i, xyz);
    }

    return copy;
}

// RC3-A6: vtkDataSet::GetPoint for all three structured dataset kinds.
API int fv_rc3a6_struct_get_point(void* p, int kind, long long index, double* xyz)
{
    if (!p || !xyz || index < 0) return 0;
    auto* data = ds(p, kind);
    if (!data || index >= data->GetNumberOfPoints()) return 0;
    data->GetPoint(static_cast<vtkIdType>(index), xyz);
    return 1;
}

API long long fv_struct_np(void* p,int k){auto q=ds(p,k);return q?q->GetNumberOfPoints():-1;}
API long long fv_struct_nc(void* p,int k){auto q=ds(p,k);return q?q->GetNumberOfCells():-1;}
API void* fv_struct_pointdata(void* p,int k){auto q=ds(p,k);if(!q)return nullptr;auto* d=q->GetPointData();if(!d)return nullptr;d->Register(nullptr);return d;}
API void* fv_struct_celldata(void* p,int k){auto q=ds(p,k);if(!q)return nullptr;auto* d=q->GetCellData();if(!d)return nullptr;d->Register(nullptr);return d;}
API void fv_struct_setpointdata(void* p,int k,void* d){auto q=ds(p,k);if(q&&d){q->GetPointData()->DeepCopy(static_cast<vtkPointData*>(d));q->Modified();}}
API void fv_struct_setcelldata(void* p,int k,void* d){auto q=ds(p,k);if(q&&d){q->GetCellData()->DeepCopy(static_cast<vtkCellData*>(d));q->Modified();}}
#undef API
}

extern "C" {
__declspec(dllexport) void vtkImageData_GetOrigin(void* p, double* x)
{
    if (p && x) static_cast<vtkImageData*>(p)->GetOrigin(x);
}
__declspec(dllexport) void vtkImageData_GetSpacing(void* p, double* x)
{
    if (p && x) static_cast<vtkImageData*>(p)->GetSpacing(x);
}
__declspec(dllexport) void vtkImageData_GetExtent(void* p, int* x)
{
    if (p && x) static_cast<vtkImageData*>(p)->GetExtent(x);
}
__declspec(dllexport) void vtkImageData_SetExtent(void* p, const int* x)
{
    if (p && x) static_cast<vtkImageData*>(p)->SetExtent(x[0], x[1], x[2], x[3], x[4], x[5]);
}
}
