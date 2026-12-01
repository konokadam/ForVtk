module vtkXMLStructuredGridReader_m
use vtk_structured_common_m
use vtkStructuredGrid_m,only:vtkStructuredGrid
use ForVtkObjectHandleABI_m, only: c_struct_reader_new
use iso_c_binding,only:c_int
implicit none
private
public :: vtkXMLStructuredGridReader
type,extends(vtkStructuredReaderBase)::vtkXMLStructuredGridReader
contains
procedure :: New => new_obj
procedure :: GetOutput => get_output
end type
contains
subroutine new_obj(this)
class(vtkXMLStructuredGridReader),intent(inout)::this
this%kind=3_c_int
call this%AdoptInternalHandle(c_struct_reader_new(this%kind))
end subroutine
subroutine get_output(this,g)
class(vtkXMLStructuredGridReader),intent(in)::this
type(vtkStructuredGrid),intent(inout)::g
call g%Delete()
call g%AdoptInternalHandle(this%GetOutputHandle())
g%kind=3_c_int
end subroutine
end module
