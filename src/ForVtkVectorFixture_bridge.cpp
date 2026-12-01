// Include OUTSIDE existing extern "C" blocks, after RC2L-D2 bridge.
#include <vtkDoubleArray.h>
extern "C" __declspec(dllexport) void* fv_ld3_make_velocity_array(){
 auto* a=vtkDoubleArray::New();
 a->SetName("Velocity");a->SetNumberOfComponents(3);
 a->InsertNextTuple3(1.0,2.0,3.0);
 a->InsertNextTuple3(-4.0,5.5,6.0);
 return a; // caller owns one VTK reference; Fortran Delete balances it.
}
