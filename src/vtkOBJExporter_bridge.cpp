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
class RC2KD2OBJExportState : public vtkObject {
public:
  static RC2KD2OBJExportState* New();
  vtkTypeMacro(RC2KD2OBJExportState, vtkObject);
  vtkSmartPointer<vtkOBJExporter> exporter;
  vtkSmartPointer<vtkRenderWindow> window;
  vtkSmartPointer<vtkRenderer> renderer;
  vtkSmartPointer<vtkPolyDataMapper> mapper;
  vtkSmartPointer<vtkActor> actor;
  std::string prefix;
protected:
  RC2KD2OBJExportState() {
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
  ~RC2KD2OBJExportState() override = default;
private:
  RC2KD2OBJExportState(const RC2KD2OBJExportState&)=delete;
  void operator=(const RC2KD2OBJExportState&)=delete;
};
vtkStandardNewMacro(RC2KD2OBJExportState);
extern "C" {
__declspec(dllexport) void* fv_kd2_obj_export_new() {return RC2KD2OBJExportState::New();}
__declspec(dllexport) void fv_kd2_obj_export_prefix(void* p,const char* name) {
  if(!p || !name) return;
  auto* s=static_cast<RC2KD2OBJExportState*>(p);
  s->prefix=name;
  s->exporter->SetFilePrefix(name);
}
__declspec(dllexport) int fv_kd2_obj_export_input(void* p,void* data) {
  if(!p || !data) return 0;
  auto* s=static_cast<RC2KD2OBJExportState*>(p);
  auto* mesh=vtkPolyData::SafeDownCast(static_cast<vtkObjectBase*>(data));
  if(!mesh || mesh->GetNumberOfPoints()==0 || mesh->GetNumberOfPolys()==0) return 0;
  s->mapper->SetInputData(mesh);
  return 1;
}
__declspec(dllexport) int fv_kd2_obj_export_write(void* p) {
  if(!p) return 0;
  auto* s=static_cast<RC2KD2OBJExportState*>(p);
  if(s->prefix.empty() || !s->mapper->GetInput()) return 0;
  s->exporter->Write();
  namespace fs=std::filesystem;
  std::error_code ec;
  auto a=fs::path(s->prefix+".obj"), b=fs::path(s->prefix+".mtl");
  return fs::is_regular_file(a,ec) && fs::file_size(a,ec)>0 &&
         fs::is_regular_file(b,ec) && fs::file_size(b,ec)>0 ? 1 : 0;
}
}
