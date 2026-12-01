// Native vtkRenderWindowInteractor ABI.
#include <vtkRenderWindowInteractor.h>
#include <vtkRenderWindow.h>
#define API __declspec(dllexport)

extern "C" {
__declspec(dllexport) void* fv_interactor_new() { return vtkRenderWindowInteractor::New(); }
}

extern "C" {
__declspec(dllexport) void fv_interactor_set_window(void* i, void* w) {
    if(i && w) static_cast<vtkRenderWindowInteractor*>(i)->SetRenderWindow(static_cast<vtkRenderWindow*>(w));
}
}

extern "C" {
__declspec(dllexport) int fv_interactor_has_window(void* i) {
    return i && static_cast<vtkRenderWindowInteractor*>(i)->GetRenderWindow() ? 1 : 0;
}
}

extern "C" {
__declspec(dllexport) void fv_interactor_initialize(void* i) {
    if(i) static_cast<vtkRenderWindowInteractor*>(i)->Initialize();
}
}

extern "C" {
__declspec(dllexport) void fv_interactor_start(void* i) {
    if(i) static_cast<vtkRenderWindowInteractor*>(i)->Start();
}
}

