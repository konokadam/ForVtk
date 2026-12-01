module vtkXMLRectilinearGridReader_m
use vtk_structured_common_m
use vtkRectilinearGrid_m,only:vtkRectilinearGrid
use ForVtkObjectHandleABI_m, only: c_struct_reader_new
use iso_c_binding,only:c_int
implicit none
private
public :: vtkXMLRectilinearGridReader
type,extends(vtkStructuredReaderBase)::vtkXMLRectilinearGridReader
contains
procedure :: New => new_obj
procedure :: GetOutput => get_output
end type
contains
subroutine new_obj(this)
class(vtkXMLRectilinearGridReader),intent(inout)::this
this%kind=2_c_int
call this%AdoptInternalHandle(c_struct_reader_new(this%kind))
end subroutine
subroutine get_output(this,g)
class(vtkXMLRectilinearGridReader),intent(in)::this
type(vtkRectilinearGrid),intent(inout)::g
call g%Delete()
call g%AdoptInternalHandle(this%GetOutputHandle())
g%kind=2_c_int
end subroutine
end module
