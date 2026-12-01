module vtkXMLStructuredGridWriter_m
use vtk_structured_common_m
use vtkStructuredGrid_m,only:vtkStructuredGrid
use ForVtkObjectHandleABI_m, only: c_struct_writer_new
use iso_c_binding,only:c_int
implicit none
private
public :: vtkXMLStructuredGridWriter
type,extends(vtkStructuredWriterBase)::vtkXMLStructuredGridWriter
contains
procedure :: New => new_obj
procedure :: SetInputData => set_input
end type
contains
subroutine new_obj(this)
class(vtkXMLStructuredGridWriter),intent(inout)::this
this%kind=3_c_int
call this%AdoptInternalHandle(c_struct_writer_new(this%kind))
end subroutine
subroutine set_input(this,g)
class(vtkXMLStructuredGridWriter),intent(inout)::this
type(vtkStructuredGrid),intent(in)::g
call this%SetInputHandle(g%GetInternalHandle())
end subroutine
end module
