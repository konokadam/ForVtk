// Include in bridge.cpp OUTSIDE existing extern "C" blocks.
#include <vtkOBJExporter.h>
#include <vtkPolyData.h>
#include <vtkPolyDataMapper.h>
#include <vtkActor.h>
#include <vtkRenderer.h>
#include <vtkRenderWindow.h>
#include <vtkObject.h>
#include <vtkObjectFactory.h>
#include <vtkSmartPointer.h>
#include <filesystem>
#include <string>

// A vtkObject-derived lifetime holder is required by vtkObjectHandle%Delete().
class ForVtkOBJExportState : public vtkObject {
public:
  static ForVtkOBJExportState* New();
  vtkTypeMacro(ForVtkOBJExportState, vtkObject);
  vtkSmartPointer<vtkOBJExporter> exporter;
  vtkSmartPointer<vtkRenderWindow> window;
  vtkSmartPointer<vtkRenderer> renderer;
  vtkSmartPointer<vtkPolyDataMapper> mapper;
  vtkSmartPointer<vtkActor> actor;
  std::string prefix;
protected:
  ForVtkOBJExportState() {
    exporter=vtkSmartPointer<vtkOBJExporter>::New();
    window=vtkSmartPointer<vtkRenderWindow>::New();
    renderer=vtkSmartPointer<vtkRenderer>::New();
    mapper=vtkSmartPointer<vtkPolyDataMapper>::New();
    actor=vtkSmartPointer<vtkActor>::New();
    actor->SetMapper(mapper);
    renderer->AddActor(actor);
    window->AddRenderer(renderer);
    window->SetOffScreenRendering(1);
    exporter->SetRenderWindow(window);
  }
  ~ForVtkOBJExportState() override = default;
private:
  ForVtkOBJExportState(const ForVtkOBJExportState&)=delete;
  void operator=(const ForVtkOBJExportState&)=delete;
};
vtkStandardNewMacro(ForVtkOBJExportState);
extern "C" {
__declspec(dllexport) void* ForVtkOBJExportState_New() {return ForVtkOBJExportState::New();}
__declspec(dllexport) void ForVtkOBJExportState_SetFilePrefix(void* p,const char* name) {
  if(!p || !name) return;
  auto* s=static_cast<ForVtkOBJExportState*>(p);
  s->prefix=name;
  s->exporter->SetFilePrefix(name);
}
__declspec(dllexport) int ForVtkOBJExportState_SetInputData(void* p,void* data) {
  if(!p || !data) return 0;
  auto* s=static_cast<ForVtkOBJExportState*>(p);
  auto* mesh=vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(data));
  if(!mesh || mesh->GetNumberOfPoints()==0 || mesh->GetNumberOfPolys()==0) return 0;
  s->mapper->SetInputData(mesh);
  return 1;
}
__declspec(dllexport) int ForVtkOBJExportState_Write(void* p) {
  if(!p) return 0;
  auto* s=static_cast<ForVtkOBJExportState*>(p);
  if(s->prefix.empty() || !s->mapper->GetInput()) return 0;
  s->exporter->Write();
  namespace fs=std::filesystem;
  std::error_code ec;
  auto a=fs::path(s->prefix+".obj"), b=fs::path(s->prefix+".mtl");
  return fs::is_regular_file(a,ec) && fs::file_size(a,ec)>0 &&
         fs::is_regular_file(b,ec) && fs::file_size(b,ec)>0 ? 1 : 0;
}
}
