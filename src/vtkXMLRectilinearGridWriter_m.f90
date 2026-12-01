module vtkXMLRectilinearGridWriter_m
use vtk_structured_common_m
use vtkRectilinearGrid_m,only:vtkRectilinearGrid
use ForVtkObjectHandleABI_m, only: c_struct_writer_new
use iso_c_binding,only:c_int
implicit none
private
public :: vtkXMLRectilinearGridWriter
type,extends(vtkStructuredWriterBase)::vtkXMLRectilinearGridWriter
contains
procedure :: New => new_obj
procedure :: SetInputData => set_input
end type
contains
subroutine new_obj(this)
class(vtkXMLRectilinearGridWriter),intent(inout)::this
this%kind=2_c_int
call this%AdoptInternalHandle(c_struct_writer_new(this%kind))
end subroutine
subroutine set_input(this,g)
class(vtkXMLRectilinearGridWriter),intent(inout)::this
type(vtkRectilinearGrid),intent(in)::g
call this%SetInputHandle(g%GetInternalHandle())
end subroutine
end module
