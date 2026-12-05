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


#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <vtkNew.h>
#include <cstdint>
#include <new>

namespace {
using KeyCallback = void (*)(int, void*);
struct KeyObserverState {
    KeyCallback callback;
    void* context;
};
}

extern "C" {
API std::int64_t fv_interactor_add_key_observer(void* i, KeyCallback callback, void* context) {
    if (!i || !callback) return 0;
    auto* state = new (std::nothrow) KeyObserverState{callback, context};
    if (!state) return 0;
    vtkNew<vtkCallbackCommand> command;
    command->SetClientData(state);
    command->SetClientDataDeleteCallback([](void* p) { delete static_cast<KeyObserverState*>(p); });
    command->SetCallback([](vtkObject* caller, unsigned long, void* data, void*) {
        auto* interactor = static_cast<vtkRenderWindowInteractor*>(caller);
        auto* state = static_cast<KeyObserverState*>(data);
        state->callback(static_cast<unsigned char>(interactor->GetKeyCode()), state->context);
    });
    return static_cast<std::int64_t>(static_cast<vtkRenderWindowInteractor*>(i)->AddObserver(
        vtkCommand::KeyPressEvent, command));
}
API void fv_interactor_remove_observer(void* i, std::int64_t tag) {
    if (i && tag > 0 && static_cast<std::uint64_t>(tag) <= static_cast<unsigned long>(-1))
        static_cast<vtkRenderWindowInteractor*>(i)->RemoveObserver(static_cast<unsigned long>(tag));
}
API void fv_interactor_key_press_event(void* i) {
    if (i) static_cast<vtkRenderWindowInteractor*>(i)->KeyPressEvent();
}
API void fv_interactor_invoke_key_event(void* i) {
    if (i) static_cast<vtkRenderWindowInteractor*>(i)->InvokeEvent(vtkCommand::KeyPressEvent);
}
API void fv_interactor_set_key_code(void* i, int key) {
    if (i) static_cast<vtkRenderWindowInteractor*>(i)->SetKeyCode(static_cast<char>(key));
}
}

// Character events are distinct from KeyPressEvent in native VTK.
namespace {
using CharCallback = int (*)(int, void*);
class CharObserver final : public vtkCommand {
public:
    static CharObserver* New() { return new CharObserver; }
    CharCallback callback = nullptr;
    void* context = nullptr;
    void Execute(vtkObject* caller, unsigned long, void*) override {
        this->SetAbortFlag(0);
        auto* interactor = static_cast<vtkRenderWindowInteractor*>(caller);
        if (callback(static_cast<unsigned char>(interactor->GetKeyCode()), context) != 0)
            this->SetAbortFlag(1);
    }
};
}
extern "C" {
API std::int64_t fv_interactor_add_char_observer(void* i, CharCallback callback, void* context) {
    if (!i || !callback) return 0;
    vtkNew<CharObserver> command;
    command->callback = callback;
    command->context = context;
    return static_cast<std::int64_t>(static_cast<vtkRenderWindowInteractor*>(i)->AddObserver(
        vtkCommand::CharEvent, command, 1.0f));
}
API int fv_interactor_invoke_char_event(void* i) {
    return i ? static_cast<vtkRenderWindowInteractor*>(i)->InvokeEvent(vtkCommand::CharEvent) : 0;
}
}
