// ForVtk-specific internal diagnostic: force an actual reference to IOExodus.
// Linking a DLL import library without any referenced symbol can be optimized away.
#include <vtkExodusIIReader.h>
extern "C" __declspec(dllexport) int forvtk_stage14k18f_exodus_probe() {
    vtkExodusIIReader* reader = vtkExodusIIReader::New();
    if (!reader) return 0;
    reader->Delete();
    return 1;
}
