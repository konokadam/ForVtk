program example_fbs_classes
use vtkPoints_m
use vtkUnstructuredGrid_m
use vtkXMLUnstructuredGridReader_m
use vtkXMLUnstructuredGridWriter_m
use iso_fortran_env,only:real64,int64
implicit none
type(vtkPoints)::pts,copypts
type(vtkUnstructuredGrid)::g,readback
type(vtkXMLUnstructuredGridReader)::reader
type(vtkXMLUnstructuredGridWriter)::writer
integer(int64)::a,b,c,id
real(real64)::x(3)
logical::ok
call pts%New()
a=pts%InsertNextPoint([0._real64,0._real64,0._real64])
b=pts%InsertNextPoint([1._real64,0._real64,0._real64])
c=pts%InsertNextPoint([0._real64,1._real64,0._real64])
call g%New()
call g%SetPoints(pts)
id=g%ForVtkInsertNextTriangle(a,b,c)
if(id<0)error stop "triangle"
call writer%New()
call writer%SetFileName("fbs_classes.vtu")
call writer%SetInputData(g)
if(writer%Write()/=1)error stop "writer"
call reader%New()
call reader%SetFileName("fbs_classes.vtu")
call reader%Update(ok)
if(.not.ok)error stop "reader"
call reader%GetOutput(readback)
if(readback%GetNumberOfPoints()/=3 .or. readback%GetNumberOfCells()/=1)error stop "topology"
call readback%GetPoints(copypts)
call copypts%GetPoint(1_int64,x,ok)
if(.not.ok.or.abs(x(1)-1._real64)>1.e-12_real64)error stop "GetPoint"
call copypts%SetPoint(1_int64,[2._real64,0._real64,0._real64],ok)
if(.not.ok)error stop "SetPoint"
call readback%SetPoints(copypts)
call writer%SetFileName("fbs_classes_modified.vtu")
call writer%SetInputData(readback)
if(writer%Write()/=1)error stop "modified write"
print *,"Class and data round-trip completed successfully."
end program
