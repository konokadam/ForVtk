// Native vtkActor ABI operations.
#include <vtkActor.h>
#include <vtkDataSetMapper.h>
#include <vtkProperty.h>

extern "C" {
__declspec(dllexport) void* fv_actor_new() { return vtkActor::New(); }
__declspec(dllexport) void fv_actor_mapper(void* a, void* m) {
    if (a && m) static_cast<vtkActor*>(a)->SetMapper(static_cast<vtkDataSetMapper*>(m));
}
__declspec(dllexport) int fv_actor_has_mapper(void* a) {
    return a && static_cast<vtkActor*>(a)->GetMapper() ? 1 : 0;
}
__declspec(dllexport) void* fv_actor_property(void* a) {
    if (!a) return nullptr;
    auto* p = static_cast<vtkActor*>(a)->GetProperty();
    if (p) p->Register(nullptr);
    return p;
}
}
