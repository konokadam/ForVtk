#include <vtkOBJReader.h>
#include <vtkPolyData.h>
#include <vtkObjectBase.h>
#include <vtkErrorCode.h>

extern "C" {
__declspec(dllexport) void* fv_kb_obj_reader_new() { return vtkOBJReader::New(); }
__declspec(dllexport) void fv_kb_obj_reader_file(void* p, const char* s) {
  if (p && s) static_cast<vtkOBJReader*>(p)->SetFileName(s);
}
__declspec(dllexport) int fv_kb_obj_reader_update(void* p) {
  if (!p) return 0;
  auto* r = static_cast<vtkOBJReader*>(p);
  r->Update();
  auto* d = r->GetOutput();
  return (r->GetErrorCode() == vtkErrorCode::NoError && d && d->GetNumberOfPoints() > 0 && d->GetNumberOfCells() > 0) ? 1 : 0;
}
__declspec(dllexport) void* fv_kb_obj_reader_output(void* p) {
  if (!p) return nullptr;
  auto* d = static_cast<vtkOBJReader*>(p)->GetOutput();
  if (!d) return nullptr;
  auto* copy = vtkPolyData::New();
  copy->ShallowCopy(d);
  return copy; // owned by Fortran vtkObjectHandle, released via Delete()
}
}
