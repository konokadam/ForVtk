program example_fbs_classes
use vtkPoints_m
use vtkUnstructuredGrid_m
use vtkXMLUnstructuredGridReader_m
use vtkXMLUnstructuredGridWriter_m
use vtk_precision_m, only: rp, id
implicit none
type(vtkPoints)::pts,copypts
type(vtkUnstructuredGrid)::g,readback
type(vtkXMLUnstructuredGridReader)::reader
type(vtkXMLUnstructuredGridWriter)::writer
integer(id)::a,b,c,element_id
real(rp)::x(3)
logical::ok
call pts%New()
a=pts%InsertNextPoint([0._rp,0._rp,0._rp])
b=pts%InsertNextPoint([1._rp,0._rp,0._rp])
c=pts%InsertNextPoint([0._rp,1._rp,0._rp])
call g%New()
call g%SetPoints(pts)
element_id=g%ForVtkInsertNextTriangle(a,b,c)
if(element_id<0)error stop "triangle"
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
call copypts%GetPoint(1_id,x,ok)
if(.not.ok.or.abs(x(1)-1._rp)>1.e-12_rp)error stop "GetPoint"
call copypts%SetPoint(1_id,[2._rp,0._rp,0._rp],ok)
if(.not.ok)error stop "SetPoint"
call readback%SetPoints(copypts)
call writer%SetFileName("fbs_classes_modified.vtu")
call writer%SetInputData(readback)
if(writer%Write()/=1)error stop "modified write"
print *,"Class and data round-trip completed successfully."
end program
