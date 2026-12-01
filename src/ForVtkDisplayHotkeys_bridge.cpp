#include <cstdio>
#include <vtkCellTypes.h>
#include <vector>
#include <cstdio>
#include <vtkImageData.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkXMLImageDataReader.h>
#include <vtkXMLImageDataWriter.h>
#include <vtkXMLRectilinearGridReader.h>
#include <vtkXMLRectilinearGridWriter.h>
#include <vtkXMLStructuredGridReader.h>
#include <vtkXMLStructuredGridWriter.h>
#include <vtkDataSet.h>
#include <vtkXMLReader.h>
#include <vtkXMLWriter.h>
#include <vtkPolyData.h>
#include <vtkCellArray.h>
#include <vtkXMLPolyDataReader.h>
#include <vtkXMLPolyDataWriter.h>
#include <vtkObjectBase.h>
#include <vtkDoubleArray.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataSetAttributes.h>
#include <vtkDataArray.h>
#include <string>
#include <vtkPoints.h>
#include <vtkUnstructuredGrid.h>
#include <vtkXMLUnstructuredGridReader.h>
#include <vtkXMLUnstructuredGridWriter.h>
#include <vtkCellType.h>
#include <vtkNew.h>
#include <vtkSmartPointer.h>

#define API __declspec(dllexport)

// BEGIN inlined: #include "rc3b6_hotkeys_bridge.inc"
#include <vtkActor.h>
#include <vtkProperty.h>
#include <vtkRenderWindow.h>
#include <vtkRenderWindowInteractor.h>
#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <vtkInteractorStyleTrackballCamera.h>
#include <vtkObjectFactory.h>
#include <string>
#include <iostream>

// Keep standard camera navigation, but reserve 1..4 for ForVtk display modes.
// vtkInteractorStyle's default OnChar() maps '3' to stereo toggling.
class ForVtkDisplayInteractorStyle : public vtkInteractorStyleTrackballCamera {
public:
    static ForVtkDisplayInteractorStyle* New();
    vtkTypeMacro(ForVtkDisplayInteractorStyle, vtkInteractorStyleTrackballCamera);
    void OnChar() override {
        if (this->Interactor) {
            const char key = this->Interactor->GetKeyCode();
            const char* sym = this->Interactor->GetKeySym();
            const bool number = key >= '1' && key <= '4';
            const bool keypad = sym && (
                std::string(sym) == "KP_1" || std::string(sym) == "KP_2" ||
                std::string(sym) == "KP_3" || std::string(sym) == "KP_4");
            if (number || keypad || key == 't' || key == 'T' ||
                key == 'p' || key == 'P' || key == 'b' || key == 'B') return;
        }
        this->Superclass::OnChar();
    }
};
vtkStandardNewMacro(ForVtkDisplayInteractorStyle);

extern "C" __declspec(dllexport) int fv_enable_display_hotkeys(void* interactorPtr, void* actorPtr) {
    if (!interactorPtr || !actorPtr) return 0;
    auto* iren = static_cast<vtkRenderWindowInteractor*>(interactorPtr);
    auto* actor = static_cast<vtkActor*>(actorPtr);
    if (!iren->GetRenderWindow() || !actor->GetProperty()) return 0;
    auto* callback = vtkCallbackCommand::New();
    callback->SetClientData(actor);
    callback->SetCallback([](vtkObject* caller, unsigned long, void* clientData, void*) {
        auto* interactor = vtkRenderWindowInteractor::SafeDownCast(caller);
        auto* target = static_cast<vtkActor*>(clientData);
        if (!interactor || !target || !target->GetProperty()) return;
        std::string key = interactor->GetKeySym() ? interactor->GetKeySym() : "";
        // Accept top-row and numeric-keypad keys; preserve original 1..4 API.
        if (key == "KP_1") key = "1";
        else if (key == "KP_2") key = "2";
        else if (key == "KP_3") key = "3";
        else if (key == "KP_4") key = "4";
        vtkProperty* p = target->GetProperty();
        if (key == "1") { p->SetRepresentationToSurface(); p->EdgeVisibilityOff(); }
        else if (key == "2") { p->SetRepresentationToWireframe(); p->EdgeVisibilityOff(); }
        else if (key == "3") { p->SetRepresentationToSurface(); p->EdgeVisibilityOn(); }
        else if (key == "4") { p->SetRepresentationToPoints(); p->EdgeVisibilityOff(); }
        else return;
        const char* mode_name = (key == "1") ? "Surface" :
                                (key == "2") ? "Wireframe" :
                                (key == "3") ? "Surface+Edges" : "Points";
        std::cout << "RC3-B8 HOTKEY: " << key << " -> " << mode_name << std::endl;
        if (interactor->GetRenderWindow()) interactor->GetRenderWindow()->Render();
    });
    // Install before event dispatch. Interactor retains its own reference.
    auto* style = ForVtkDisplayInteractorStyle::New();
    iren->SetInteractorStyle(style);
    style->Delete();
    iren->AddObserver(vtkCommand::KeyPressEvent, callback);
    callback->Delete();
    return 1;
}
// END inlined: src/rc3b6_hotkeys_bridge.inc
