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

// BEGIN inlined: #include "rc3c2b_hotkeys_bridge.inc"
#include <vtkRenderWindowInteractor.h>
#include <vtkRenderWindow.h>
#include <vtkDataSetMapper.h>
#include <vtkLookupTable.h>
#include <vtkScalarBarActor.h>
#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <string>
#include <iostream>

struct ForVtkScalarHotkeyState {
    vtkDataSetMapper* mapper;
    vtkLookupTable* lut;
    vtkScalarBarActor* bar;
    bool visible;
};

extern "C" API int fv_c2b_enable_scalar_hotkeys(void* i, void* m, void* l, void* b) {
    if (!i || !m || !l || !b) return 0;
    auto* iren = static_cast<vtkRenderWindowInteractor*>(i);
    if (!iren->GetRenderWindow()) return 0;
    auto* state = new ForVtkScalarHotkeyState{
        static_cast<vtkDataSetMapper*>(m), static_cast<vtkLookupTable*>(l),
        static_cast<vtkScalarBarActor*>(b), true};
    auto* callback = vtkCallbackCommand::New();
    callback->SetClientData(state);
    callback->SetClientDataDeleteCallback([](void* data) {
        delete static_cast<ForVtkScalarHotkeyState*>(data);
    });
    callback->SetCallback([](vtkObject* caller, unsigned long, void* data, void*) {
        auto* iren = vtkRenderWindowInteractor::SafeDownCast(caller);
        auto* s = static_cast<ForVtkScalarHotkeyState*>(data);
        if (!iren || !s) return;
        const std::string key = iren->GetKeySym() ? iren->GetKeySym() : "";
        if (key == "t" || key == "T" || key == "p" || key == "P") {
            const bool temp = (key == "t" || key == "T");
            const double lo = temp ? 100.0 : 0.0;
            const double hi = temp ? 350.0 : 1.0;
            s->mapper->SelectColorArray(temp ? "temperature" : "pressure");
            s->mapper->SetScalarRange(lo, hi);
            s->lut->SetRange(lo, hi);
            s->lut->Build();
            s->bar->SetTitle(temp ? "Temperature" : "Pressure");
            s->mapper->Modified();
            std::cout << "RC3-C2B VARIABLE: " << (temp ? "Temperature" : "Pressure") << std::endl;
        } else if (key == "b" || key == "B") {
            s->visible = !s->visible;
            s->bar->SetVisibility(s->visible ? 1 : 0);
            std::cout << "RC3-C2B SCALAR BAR: " << (s->visible ? "ON" : "OFF") << std::endl;
        } else {
            return;
        }
        if (iren->GetRenderWindow()) iren->GetRenderWindow()->Render();
    });
    iren->AddObserver(vtkCommand::KeyPressEvent, callback);
    callback->Delete();
    return 1;
}
// END inlined: src/rc3c2b_hotkeys_bridge.inc
// BEGIN inlined: #include "rc3c7_cell_field_bridge.inc"
#include <vtkDataSetMapper.h>
#include <vtkRenderWindowInteractor.h>
#include <vtkRenderWindow.h>
#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <string>
#include <iostream>

extern "C" API int fv_rc3c7_enable_association_hotkeys(void* i,void* m) {
    if(!i || !m) return 0;
    auto* iren=static_cast<vtkRenderWindowInteractor*>(i);
    if(!iren->GetRenderWindow()) return 0;
    auto* mapper=static_cast<vtkDataSetMapper*>(m);
    auto* cb=vtkCallbackCommand::New();
    cb->SetClientData(mapper);
    cb->SetCallback([](vtkObject* caller,unsigned long,void* data,void*) {
        auto* iren=vtkRenderWindowInteractor::SafeDownCast(caller);
        auto* mapper=static_cast<vtkDataSetMapper*>(data);
        if(!iren || !mapper) return;
        const std::string key=iren->GetKeySym()?iren->GetKeySym():"";
        if(key=="n" || key=="N") {
            mapper->SetScalarModeToUsePointFieldData();
            std::cout<<"RC3-C7 ASSOCIATION: POINT"<<std::endl;
        } else if(key=="h" || key=="H") {
            mapper->SetScalarModeToUseCellFieldData();
            std::cout<<"RC3-C7 ASSOCIATION: CELL"<<std::endl;
        } else return;
        mapper->Modified();
        if(iren->GetRenderWindow()) iren->GetRenderWindow()->Render();
    });
    iren->AddObserver(vtkCommand::KeyPressEvent,cb);
    cb->Delete();
    return 1;
}
// END inlined: src/rc3c7_cell_field_bridge.inc
// BEGIN inlined: #include "rc3c8_range_bridge.inc"
#include <vtkDataSetMapper.h>
#include <vtkDataSet.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataArray.h>
#include <vtkLookupTable.h>
#include <vtkScalarBarActor.h>
#include <vtkRenderWindowInteractor.h>
#include <vtkRenderWindow.h>
#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <iostream>
#include <string>
#include <cmath>
struct ForVtkC8State {
    vtkDataSetMapper* mapper;
    vtkLookupTable* lut;
    vtkScalarBarActor* bar;
    bool point = true;
    bool temperature = true;
    bool automatic = true;
    bool visible = true;
};
extern "C" API int fv_rc3c8_enable_range_hotkeys(void* i,void* m,void* l,void* b) {
    if (!i || !m || !l || !b) return 0;
    auto* iren=static_cast<vtkRenderWindowInteractor*>(i);
    if (!iren->GetRenderWindow()) return 0;
    auto* s=new ForVtkC8State{static_cast<vtkDataSetMapper*>(m),
        static_cast<vtkLookupTable*>(l),static_cast<vtkScalarBarActor*>(b)};
    auto* cb=vtkCallbackCommand::New();
    cb->SetClientData(s);
    cb->SetClientDataDeleteCallback([](void* p){delete static_cast<ForVtkC8State*>(p);});
    cb->SetCallback([](vtkObject* caller,unsigned long,void* p,void*){
        auto* iren=vtkRenderWindowInteractor::SafeDownCast(caller);
        auto* s=static_cast<ForVtkC8State*>(p);
        if(!iren || !s) return;
        const std::string key=iren->GetKeySym()?iren->GetKeySym():"";
        if(key=="n" || key=="N") s->point=true;
        else if(key=="h" || key=="H") s->point=false;
        else if(key=="t" || key=="T") s->temperature=true;
        else if(key=="p" || key=="P") s->temperature=false;
        else if(key=="a" || key=="A") s->automatic=true;
        else if(key=="m" || key=="M") s->automatic=false;
        else if(key=="b" || key=="B") {
            s->visible=!s->visible;
            s->bar->SetVisibility(s->visible?1:0);
            iren->GetRenderWindow()->Render();
            return;
        } else return;
        const char* name=s->temperature?"temperature":"pressure";
        if(s->point) s->mapper->SetScalarModeToUsePointFieldData();
        else s->mapper->SetScalarModeToUseCellFieldData();
        s->mapper->SelectColorArray(name);
        double range[2]={s->temperature?100.0:0.0,s->temperature?350.0:1.0};
        if(s->automatic) {
            auto* dataset=s->mapper->GetInput();
            vtkDataArray* a=nullptr;
            if(dataset) {
                a=s->point?dataset->GetPointData()->GetArray(name)
                          :dataset->GetCellData()->GetArray(name);
            }
            if(a && a->GetNumberOfTuples()>0) a->GetRange(range,0);
            else {std::cerr<<"RC3-C8: missing or empty array "<<name<<std::endl;return;}
        }
        if(!std::isfinite(range[0]) || !std::isfinite(range[1])) return;
        if(range[0]==range[1]) {range[0]-=0.5;range[1]+=0.5;}
        s->mapper->SetScalarRange(range[0],range[1]);
        s->lut->SetRange(range[0],range[1]);
        s->lut->Build();
        s->bar->SetTitle(s->temperature?"Temperature":"Pressure");
        s->mapper->Modified();
        std::cout<<"RC3-C8 "<<(s->point?"POINT":"CELL")<<" "<<name
                 <<" "<<(s->automatic?"AUTO":"MANUAL")
                 <<" range=["<<range[0]<<","<<range[1]<<"]"<<std::endl;
        iren->GetRenderWindow()->Render();
    });
    iren->AddObserver(vtkCommand::KeyPressEvent,cb);
    cb->Delete();
    return 1;
}
// END inlined: src/rc3c8_range_bridge.inc
