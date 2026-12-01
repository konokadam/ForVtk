module vtkXMLPUnstructuredGridReader_m
use vtkObjectHandle_m, only: vtkObjectHandle
use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
use vtk_parallel_xml_abi_m
use iso_c_binding, only: c_associated,c_null_char,c_int
implicit none
private
public :: vtkXMLPUnstructuredGridReader
type,extends(vtkObjectHandle) :: vtkXMLPUnstructuredGridReader
contains
procedure :: New => new_obj
procedure :: SetFileName => set_file
procedure :: Update => update_obj
procedure :: GetOutput => get_output
end type
contains
subroutine new_obj(this)
class(vtkXMLPUnstructuredGridReader),intent(inout)::this
call this%Delete()
call this%AdoptInternalHandle(c_pg_new(1_c_int))
end subroutine
subroutine set_file(this,s)
class(vtkXMLPUnstructuredGridReader),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle())) &
 call c_pg_file(this%GetInternalHandle(),1_c_int,trim(s)//c_null_char)
end subroutine
subroutine update_obj(this,ok)
class(vtkXMLPUnstructuredGridReader),intent(inout)::this
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle())) &
 ok=c_pg_update(this%GetInternalHandle(),1_c_int)==1
end subroutine
subroutine get_output(this,d)
class(vtkXMLPUnstructuredGridReader),intent(in)::this
type(vtkUnstructuredGrid),intent(inout)::d
call d%Delete()
if(c_associated(this%GetInternalHandle())) &
 call d%AdoptInternalHandle(c_pg_output(this%GetInternalHandle(),1_c_int))
end subroutine
end module
