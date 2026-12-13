// Native bridge implementation.
#include <vtkPLYWriter.h>
#include <vtkPolyData.h>
#include <vtkPointData.h>
#include <vtkUnsignedCharArray.h>
#include <vtkObjectBase.h>
#include <vtkDataArray.h>
#include <vtkSmartPointer.h>
#include <cstring>
extern "C" {
__declspec(dllexport) void fv_jd_ply_set_array(void* writer,const char* name) {
 if(writer && name) static_cast<vtkPLYWriter*>(writer)->SetArrayName(name);
}
__declspec(dllexport) void fv_jd_ply_color_default(void* writer) {
 if(writer) static_cast<vtkPLYWriter*>(writer)->SetColorModeToDefault();
}
__declspec(dllexport) int fv_jd_poly_set_rgb(void* poly,const unsigned char* rgb,int n) {
 if(!poly || !rgb || n<1)return 0;
 auto* p=vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(poly));
 if(!p || p->GetNumberOfPoints()!=n)return 0;
 auto a=vtkSmartPointer<vtkUnsignedCharArray>::New();
 a->SetName("RGB");a->SetNumberOfComponents(3);a->SetNumberOfTuples(n);
 for(int i=0;i<n;++i)a->SetTypedTuple(i,rgb+3*i);
 p->GetPointData()->AddArray(a);
 p->GetPointData()->SetScalars(a);
 p->Modified();return 1;
}
__declspec(dllexport) int fv_jd_poly_get_rgb(void* poly,unsigned char* rgb,int n) {
 if(!poly || !rgb || n<1)return 0;
 auto* p=vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(poly));
 if(!p || p->GetNumberOfPoints()!=n)return 0;
 auto* a=vtkUnsignedCharArray::SafeDownCast(p->GetPointData()->GetArray("RGB"));
 if(!a)a=vtkUnsignedCharArray::SafeDownCast(p->GetPointData()->GetScalars());
 if(!a || a->GetNumberOfComponents()<3 || a->GetNumberOfTuples()!=n)return 0;
 for(int i=0;i<n;++i){ auto* t=a->GetPointer(static_cast<vtkIdType>(i) * a->GetNumberOfComponents());std::memcpy(rgb+3*i,t,3); }
 return 1;
}
}
