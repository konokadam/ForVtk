#include <vtkObjectBase.h>
#include <vtkRenderWindow.h>
#include <vtkRenderWindowInteractor.h>
#include <cstdio>

extern "C" {
#define API __declspec(dllexport)
API void fv_register(void* p){if(p)static_cast<vtkObjectBase*>(p)->Register(nullptr);}
API void fv_delete(void* p){if(p)static_cast<vtkObjectBase*>(p)->Delete();}
}

extern "C" __declspec(dllexport) void fv_rc3b6_lifecycle_diag(void* wptr, void* iptr, int stage) {
    auto* w = static_cast<vtkRenderWindow*>(wptr);
    auto* i = static_cast<vtkRenderWindowInteractor*>(iptr);
    std::printf("RC3-B6 DIAG stage=%d window=%s interactor=%s\n", stage,
        w ? w->GetClassName() : "NULL", i ? i->GetClassName() : "NULL");
    if (w) std::printf("RC3-B6 DIAG offscreen=%d mapped=%d never_rendered=%d size=%d,%d window_interactor_match=%d\n",
        w->GetOffScreenRendering(), w->GetMapped(), w->GetNeverRendered(),
        w->GetSize()[0], w->GetSize()[1], w->GetInteractor() == i);
    if (i) std::printf("RC3-B6 DIAG initialized=%d enabled=%d has_window=%d\n",
        i->GetInitialized(), i->GetEnabled(), i->GetRenderWindow() == w);
    std::fflush(stdout);
}
