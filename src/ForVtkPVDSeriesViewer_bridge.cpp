#include <cstdio>
#include <vtkCellTypes.h>
#include <vector>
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
#include <vtkMultiBlockDataSet.h>
#include <vtkXMLMultiBlockDataReader.h>
#include <vtkXMLMultiBlockDataWriter.h>
#include <vtkCompositeDataSet.h>
#include <vtkInformation.h>
#include <vtkDataObject.h>
#include <cstring>
#include <vtkDataSetReader.h>
#include <vtkDataSetWriter.h>
#include <vtkSTLReader.h>
#include <vtkSTLWriter.h>
#include <vtkPLYReader.h>
#include <vtkPLYWriter.h>
#include <vtkOBJReader.h>
#include <vtkErrorCode.h>
#include <vtkFieldData.h>
#include <vtkActor.h>
#include <vtkDataSetMapper.h>
#include <vtkProperty.h>
#include <vtkRenderer.h>
#include <vtkRenderWindow.h>
#include <vtkActorCollection.h>
#include <vtkRendererCollection.h>
#include <vtkRenderWindowInteractor.h>
#include <vtkObject.h>
#include <vtkLookupTable.h>
#include <vtkScalarBarActor.h>
#include <vtkContourFilter.h>
#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <vtkTextActor.h>
#include <vtkTextProperty.h>
#include <iostream>
#include <algorithm>
#include <memory>
#include <fstream>
#include <sstream>
#include <iomanip>
#include <limits>
#include <cmath>

#define API __declspec(dllexport)

// BEGIN inlined: #include "stage14k3_pvd_hotkeys_bridge.inc"
// ForVtk-specific convenience bridge: PVD step switching, not a native VTK API.
#include <vtkRenderWindowInteractor.h>
#include <vtkRenderWindow.h>
#include <vtkDataSetMapper.h>
#include <vtkXMLUnstructuredGridReader.h>
#include <vtkUnstructuredGrid.h>
#include <vtkSmartPointer.h>
#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <vtkRenderer.h>
#include <vtkRendererCollection.h>
#include <vtkTextActor.h>
#include <vtkTextProperty.h>
#include <string>
#include <iostream>
struct ForVtkPVDHotkeyState {
    vtkSmartPointer<vtkDataSetMapper> mapper;
    vtkSmartPointer<vtkUnstructuredGrid> grids[2];
    int step = 0;
    vtkSmartPointer<vtkTextActor> timeLabel;
};
extern "C" API int fv_stage14k3_enable_pvd_hotkeys(void* i, void* m, const char* f0, const char* f1) {
    if (!i || !m || !f0 || !f1) return 0;
    auto* iren = static_cast<vtkRenderWindowInteractor*>(i);
    if (!iren->GetRenderWindow()) return 0;
    auto* renderers = iren->GetRenderWindow()->GetRenderers();
    auto* renderer = renderers ? renderers->GetFirstRenderer() : nullptr;
    if (!renderer) return 0;
    auto* state = new ForVtkPVDHotkeyState{};
    state->mapper = static_cast<vtkDataSetMapper*>(m);
    state->timeLabel = vtkSmartPointer<vtkTextActor>::New();
    state->timeLabel->SetInput("Time = 0.0  (step 1/2)");
    state->timeLabel->GetPositionCoordinate()->SetCoordinateSystemToNormalizedViewport();
    state->timeLabel->SetPosition(0.025, 0.93);
    state->timeLabel->GetTextProperty()->SetFontSize(25);
    state->timeLabel->GetTextProperty()->SetColor(1.0, 1.0, 1.0);
    state->timeLabel->GetTextProperty()->SetBold(1);
    renderer->AddViewProp(state->timeLabel);
    const char* paths[2] = {f0, f1};
    for (int j=0; j<2; ++j) {
        auto reader = vtkSmartPointer<vtkXMLUnstructuredGridReader>::New();
        reader->SetFileName(paths[j]);
        reader->Update();
        if (!reader->GetOutput() || reader->GetOutput()->GetNumberOfPoints()==0) {
            renderer->RemoveViewProp(state->timeLabel);
            delete state;
            return 0;
        }
        state->grids[j] = vtkSmartPointer<vtkUnstructuredGrid>::New();
        state->grids[j]->ShallowCopy(reader->GetOutput());
    }
    state->mapper->SetInputData(state->grids[0]);
    auto* cb = vtkCallbackCommand::New();
    cb->SetClientData(state);
    cb->SetClientDataDeleteCallback([](void* p){delete static_cast<ForVtkPVDHotkeyState*>(p);});
    cb->SetCallback([](vtkObject* caller, unsigned long, void* data, void*) {
        auto* iren = vtkRenderWindowInteractor::SafeDownCast(caller);
        auto* s = static_cast<ForVtkPVDHotkeyState*>(data);
        if (!iren || !s) return;
        std::string key = iren->GetKeySym() ? iren->GetKeySym() : "";
        int next = s->step;
        if (key == "Right") next = 1;
        else if (key == "Left") next = 0;
        else return;
        s->step = next;
        s->mapper->SetInputData(s->grids[next]);
        s->mapper->Modified();
        s->timeLabel->SetInput(next == 0 ? "Time = 0.0  (step 1/2)" : "Time = 1.0  (step 2/2)");
        if (iren->GetRenderWindow()) iren->GetRenderWindow()->Render();
        std::cout << "STAGE14K3 STEP=" << (next+1) << " TIME=" << next << std::endl;
    });
    iren->AddObserver(vtkCommand::KeyPressEvent, cb);
    cb->Delete();
    std::cout << "STAGE14K3 STEP=1 TIME=0" << std::endl;
    return 1;
}
// END inlined: src/stage14k3_pvd_hotkeys_bridge.inc

// BEGIN inlined: #include "stage14k5_pvd_series_bridge.inc"
// ForVtk-specific helper (not native VTK API): arbitrary-length PVD time navigation.
#include <vtkRenderWindowInteractor.h>
#include <vtkRenderWindow.h>
#include <vtkRenderer.h>
#include <vtkRendererCollection.h>
#include <vtkDataSetMapper.h>
#include <vtkXMLUnstructuredGridReader.h>
#include <vtkUnstructuredGrid.h>
#include <vtkSmartPointer.h>
#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <vtkTextActor.h>
#include <vtkTextProperty.h>
#include <algorithm>
#include <memory>
#include <fstream>
#include <sstream>
#include <vector>
#include <string>
#include <iomanip>
#include <iostream>
struct ForVtkPVDSeriesState {
    vtkDataSetMapper* mapper = nullptr;
    std::vector<vtkSmartPointer<vtkUnstructuredGrid>> grids;
    std::vector<double> times;
    vtkSmartPointer<vtkTextActor> label;
    int step = 0;
};
static void fv_k5_show(ForVtkPVDSeriesState* s, vtkRenderWindowInteractor* iren) {
    if (!s || !iren) return;
    s->mapper->SetInputData(s->grids[s->step]);
    s->mapper->Modified();
    std::ostringstream title;
    title << std::setprecision(10) << "Time = " << s->times[s->step]
          << "  (step " << (s->step+1) << "/" << s->grids.size() << ")";
    s->label->SetInput(title.str().c_str());
    if (iren->GetRenderWindow()) iren->GetRenderWindow()->Render();
    std::cout << "STAGE14K5 STEP=" << (s->step+1) << " TIME="
              << std::setprecision(12) << s->times[s->step] << std::endl;
}
extern "C" API int fv_stage14k5_enable_pvd_series(void* i, void* m, const char* manifest) {
    if (!i || !m || !manifest) return 0;
    auto* iren = static_cast<vtkRenderWindowInteractor*>(i);
    auto* win = iren->GetRenderWindow();
    if (!win || !win->GetRenderers()) return 0;
    auto* renderer = win->GetRenderers()->GetFirstRenderer();
    if (!renderer) return 0;
    std::ifstream in(manifest);
    if (!in) return 0;
    auto state = std::make_unique<ForVtkPVDSeriesState>();
    state->mapper = static_cast<vtkDataSetMapper*>(m);
    std::string line;
    while (std::getline(in,line)) {
        if (line.empty()) continue;
        auto tab=line.find('\t');
        if (tab==std::string::npos || tab==0 || tab+1>=line.size()) return 0;
        double time;
        try { time=std::stod(line.substr(0,tab)); } catch (...) { return 0; }
        auto reader=vtkSmartPointer<vtkXMLUnstructuredGridReader>::New();
        reader->SetFileName(line.substr(tab+1).c_str());
        reader->Update();
        if (!reader->GetOutput() || reader->GetOutput()->GetNumberOfPoints()==0) return 0;
        auto grid=vtkSmartPointer<vtkUnstructuredGrid>::New();
        grid->ShallowCopy(reader->GetOutput());
        state->grids.push_back(grid);
        state->times.push_back(time);
    }
    if (state->grids.empty()) return 0;
    state->label=vtkSmartPointer<vtkTextActor>::New();
    state->label->GetPositionCoordinate()->SetCoordinateSystemToNormalizedViewport();
    state->label->SetPosition(0.025,0.93);
    state->label->GetTextProperty()->SetFontSize(25);
    state->label->GetTextProperty()->SetColor(1.0,1.0,1.0);
    state->label->GetTextProperty()->SetBold(1);
    renderer->AddViewProp(state->label);
    auto* raw=state.release();
    auto* cb=vtkCallbackCommand::New();
    cb->SetClientData(raw);
    cb->SetClientDataDeleteCallback([](void* p){delete static_cast<ForVtkPVDSeriesState*>(p);});
    cb->SetCallback([](vtkObject* caller,unsigned long,void* data,void*) {
        auto* ir=vtkRenderWindowInteractor::SafeDownCast(caller);
        auto* s=static_cast<ForVtkPVDSeriesState*>(data);
        if (!ir || !s) return;
        const std::string key=ir->GetKeySym()?ir->GetKeySym():"";
        int next=s->step;
        if (key=="Right") next=std::min(next+1,static_cast<int>(s->grids.size())-1);
        else if (key=="Left") next=std::max(next-1,0);
        else if (key=="Home") next=0;
        else if (key=="End") next=static_cast<int>(s->grids.size())-1;
        else return;
        if (next==s->step) return;
        s->step=next;
        fv_k5_show(s,ir);
    });
    iren->AddObserver(vtkCommand::KeyPressEvent,cb);
    cb->Delete();
    fv_k5_show(raw,iren);
    return 1;
}
// END inlined: src/stage14k5_pvd_series_bridge.inc

// BEGIN inlined: #include "stage14k7_pvd_scalar_bridge.inc"
// ForVtk-specific helper (not native VTK API): arbitrary-length PVD time navigation.
#include <vtkRenderWindowInteractor.h>
#include <vtkRenderWindow.h>
#include <vtkRenderer.h>
#include <vtkRendererCollection.h>
#include <vtkDataSetMapper.h>
#include <vtkScalarBarActor.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkDataArray.h>
#include <vtkLookupTable.h>
#include <limits>
#include <cmath>
#include <vtkXMLUnstructuredGridReader.h>
#include <vtkUnstructuredGrid.h>
#include <vtkSmartPointer.h>
#include <vtkCallbackCommand.h>
#include <vtkCommand.h>
#include <vtkTextActor.h>
#include <vtkTextProperty.h>
#include <algorithm>
#include <memory>
#include <fstream>
#include <sstream>
#include <vector>
#include <string>
#include <iomanip>
#include <iostream>
struct ForVtkPVDScalarState {
    vtkDataSetMapper* mapper = nullptr;
    std::vector<vtkSmartPointer<vtkUnstructuredGrid>> grids;
    std::vector<double> times;
    vtkSmartPointer<vtkTextActor> label;
    int step = 0;
};
static void fv_k7_show(ForVtkPVDScalarState* s, vtkRenderWindowInteractor* iren) {
    if (!s || !iren) return;
    s->mapper->SetInputData(s->grids[s->step]);
    s->mapper->Modified();
    std::ostringstream title;
    title << std::setprecision(10) << "Time = " << s->times[s->step]
          << "  (step " << (s->step+1) << "/" << s->grids.size() << ")";
    s->label->SetInput(title.str().c_str());
    if (iren->GetRenderWindow()) iren->GetRenderWindow()->Render();
    std::cout << "STAGE14K7 STEP=" << (s->step+1) << " TIME="
              << std::setprecision(12) << s->times[s->step] << std::endl;
}
extern "C" API int fv_stage14k7_enable_scalar_series(void* i, void* m, void* bar_ptr, const char* manifest, const char* assoc, const char* array_name) {
    if (!i || !m || !bar_ptr || !manifest || !assoc || !array_name) return 0;
    const std::string association(assoc), selected(array_name);
    if (association != "PointData" && association != "CellData") return 0;
    if (selected.empty()) return 0;
    auto* iren = static_cast<vtkRenderWindowInteractor*>(i);
    auto* win = iren->GetRenderWindow();
    if (!win || !win->GetRenderers()) return 0;
    auto* renderer = win->GetRenderers()->GetFirstRenderer();
    if (!renderer) return 0;
    std::ifstream in(manifest);
    if (!in) return 0;
    auto state = std::make_unique<ForVtkPVDScalarState>();
    state->mapper = static_cast<vtkDataSetMapper*>(m);
    double globalMin=std::numeric_limits<double>::infinity();
    double globalMax=-std::numeric_limits<double>::infinity();
    std::string line;
    while (std::getline(in,line)) {
        if (line.empty()) continue;
        auto tab=line.find('\t');
        if (tab==std::string::npos || tab==0 || tab+1>=line.size()) return 0;
        double time;
        try { time=std::stod(line.substr(0,tab)); } catch (...) { return 0; }
        auto reader=vtkSmartPointer<vtkXMLUnstructuredGridReader>::New();
        reader->SetFileName(line.substr(tab+1).c_str());
        reader->Update();
        if (!reader->GetOutput() || reader->GetOutput()->GetNumberOfPoints()==0) return 0;
        auto grid=vtkSmartPointer<vtkUnstructuredGrid>::New();
        grid->ShallowCopy(reader->GetOutput());
        vtkDataArray* array = association=="PointData" ? grid->GetPointData()->GetArray(selected.c_str()) : grid->GetCellData()->GetArray(selected.c_str());
        if (!array || array->GetNumberOfComponents()!=1 || array->GetNumberOfTuples()==0) {
            std::cerr << "STAGE14K7 ERROR: missing or non-scalar array " << selected << " in " << line.substr(tab+1) << std::endl;
            return 0;
        }
        double range[2]; array->GetRange(range);
        if (!std::isfinite(range[0]) || !std::isfinite(range[1])) return 0;
        globalMin=std::min(globalMin,range[0]); globalMax=std::max(globalMax,range[1]);
        state->grids.push_back(grid);
        state->times.push_back(time);
    }
    if (state->grids.empty()) return 0;
    auto* mapper=state->mapper;
    if (association=="PointData") mapper->SetScalarModeToUsePointFieldData();
    else mapper->SetScalarModeToUseCellFieldData();
    mapper->SelectColorArray(selected.c_str());
    mapper->ScalarVisibilityOn();
    if (globalMax<=globalMin) globalMax=globalMin+1.0;
    mapper->SetScalarRange(globalMin,globalMax);
    auto* bar=static_cast<vtkScalarBarActor*>(bar_ptr);
    auto lut=vtkSmartPointer<vtkLookupTable>::New();
    lut->SetRange(globalMin,globalMax); lut->Build();
    mapper->SetLookupTable(lut);
    bar->SetLookupTable(lut);
    bar->SetTitle(selected.c_str());
    std::cout << "STAGE14K7 ARRAY=" << selected << " ASSOCIATION=" << association
              << " GLOBAL_RANGE=" << globalMin << "," << globalMax << std::endl;
    state->label=vtkSmartPointer<vtkTextActor>::New();
    state->label->GetPositionCoordinate()->SetCoordinateSystemToNormalizedViewport();
    state->label->SetPosition(0.025,0.93);
    state->label->GetTextProperty()->SetFontSize(25);
    state->label->GetTextProperty()->SetColor(1.0,1.0,1.0);
    state->label->GetTextProperty()->SetBold(1);
    renderer->AddViewProp(state->label);
    auto* raw=state.release();
    auto* cb=vtkCallbackCommand::New();
    cb->SetClientData(raw);
    cb->SetClientDataDeleteCallback([](void* p){delete static_cast<ForVtkPVDScalarState*>(p);});
    cb->SetCallback([](vtkObject* caller,unsigned long,void* data,void*) {
        auto* ir=vtkRenderWindowInteractor::SafeDownCast(caller);
        auto* s=static_cast<ForVtkPVDScalarState*>(data);
        if (!ir || !s) return;
        const std::string key=ir->GetKeySym()?ir->GetKeySym():"";
        int next=s->step;
        if (key=="Right") next=std::min(next+1,static_cast<int>(s->grids.size())-1);
        else if (key=="Left") next=std::max(next-1,0);
        else if (key=="Home") next=0;
        else if (key=="End") next=static_cast<int>(s->grids.size())-1;
        else return;
        if (next==s->step) return;
        s->step=next;
        fv_k7_show(s,ir);
    });
    iren->AddObserver(vtkCommand::KeyPressEvent,cb);
    cb->Delete();
    fv_k7_show(raw,iren);
    return 1;
}
// END inlined: src/stage14k7_pvd_scalar_bridge.inc
