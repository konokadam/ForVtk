module vtkRectilinearGrid_m
use vtk_structured_common_m
use ForVtkObjectHandleABI_m, only: c_struct_new
use iso_c_binding,only:c_int
implicit none
private
public :: vtkRectilinearGrid
type,extends(vtkStructuredBase)::vtkRectilinearGrid
contains
procedure :: New => new_obj
end type
contains
subroutine new_obj(this)
class(vtkRectilinearGrid),intent(inout)::this
this%kind=2_c_int
call this%AdoptInternalHandle(c_struct_new(this%kind))
end subroutine
end module
