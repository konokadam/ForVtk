#include <vtkRenderWindowInteractor.h>
#include <vtkCommand.h>
#include <vtkNew.h>
#include <cstdint>

namespace {
using Callback = void (*)(int,int,void*);
class LeftClick final : public vtkCommand {
public:
    static LeftClick* New() { return new LeftClick; }
    Callback callback = nullptr;
    void* context = nullptr;
    void Execute(vtkObject* caller, unsigned long, void*) override {
        auto* iren = vtkRenderWindowInteractor::SafeDownCast(caller);
        if (!iren || !callback) return;
        int* pos = iren->GetEventPosition();
        callback(pos[0],pos[1],context);
        this->AbortFlagOn();
    }
};
}

extern "C" __declspec(dllexport) std::int64_t fv_pick_add_left(void* p, Callback cb, void* ctx) {
    if (!p || !cb) return 0;
    vtkNew<LeftClick> cmd;
    cmd->callback = cb;
    cmd->context = ctx;
    return static_cast<vtkRenderWindowInteractor*>(p)->AddObserver(
        vtkCommand::LeftButtonPressEvent,cmd.GetPointer(),1.0f);
}

extern "C" __declspec(dllexport) void fv_pick_invoke_left(void* p,int x,int y) {
    if (!p) return;
    auto* iren = static_cast<vtkRenderWindowInteractor*>(p);
    iren->SetEventPosition(x,y);
    iren->InvokeEvent(vtkCommand::LeftButtonPressEvent);
}
