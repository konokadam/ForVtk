module vtkXMLPRectilinearGridReader_m
use vtkObjectHandle_m, only: vtkObjectHandle
use vtkRectilinearGrid_m, only: vtkRectilinearGrid
use vtk_parallel_structured_abi_m
use iso_c_binding, only: c_associated,c_null_char,c_int
implicit none
private
public :: vtkXMLPRectilinearGridReader
type,extends(vtkObjectHandle) :: vtkXMLPRectilinearGridReader
contains
procedure :: New => new_obj
procedure :: SetFileName => set_file
procedure :: Update => update_obj
procedure :: GetOutput => get_output
end type
contains
subroutine new_obj(this)
class(vtkXMLPRectilinearGridReader),intent(inout)::this
call this%Delete()
call this%AdoptInternalHandle(c_ps_new(2_c_int))
end subroutine
subroutine set_file(this,s)
class(vtkXMLPRectilinearGridReader),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle())) &
 call c_ps_file(this%GetInternalHandle(),2_c_int,trim(s)//c_null_char)
end subroutine
subroutine update_obj(this,ok)
class(vtkXMLPRectilinearGridReader),intent(inout)::this
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle())) &
 ok=c_ps_update(this%GetInternalHandle(),2_c_int)==1
end subroutine
subroutine get_output(this,d)
class(vtkXMLPRectilinearGridReader),intent(in)::this
type(vtkRectilinearGrid),intent(inout)::d
call d%Delete()
d%kind=2_c_int
if(c_associated(this%GetInternalHandle())) &
 call d%AdoptInternalHandle(c_ps_output(this%GetInternalHandle(),2_c_int))
end subroutine
end module
