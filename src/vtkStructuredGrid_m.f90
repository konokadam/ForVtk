module vtkStructuredGrid_m
use vtk_structured_common_m
use ForVtkObjectHandleABI_m, only: c_struct_new
use iso_c_binding,only:c_int
implicit none
private
public :: vtkStructuredGrid
type,extends(vtkStructuredBase)::vtkStructuredGrid
contains
procedure :: New => new_obj
end type
contains
subroutine new_obj(this)
class(vtkStructuredGrid),intent(inout)::this
this%kind=3_c_int
call this%AdoptInternalHandle(c_struct_new(this%kind))
end subroutine
end module
