module vtkXMLPPolyDataReader_m
use vtkObjectHandle_m, only: vtkObjectHandle
use vtkPolyData_m, only: vtkPolyData
use vtk_parallel_xml_abi_m
use iso_c_binding, only: c_associated,c_null_char,c_int
implicit none
private
public :: vtkXMLPPolyDataReader
type,extends(vtkObjectHandle) :: vtkXMLPPolyDataReader
contains
procedure :: New => new_obj
procedure :: SetFileName => set_file
procedure :: Update => update_obj
procedure :: GetOutput => get_output
end type
contains
subroutine new_obj(this)
class(vtkXMLPPolyDataReader),intent(inout)::this
call this%Delete()
call this%AdoptInternalHandle(c_pg_new(2_c_int))
end subroutine
subroutine set_file(this,s)
class(vtkXMLPPolyDataReader),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle())) &
 call c_pg_file(this%GetInternalHandle(),2_c_int,trim(s)//c_null_char)
end subroutine
subroutine update_obj(this,ok)
class(vtkXMLPPolyDataReader),intent(inout)::this
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle())) &
 ok=c_pg_update(this%GetInternalHandle(),2_c_int)==1
end subroutine
subroutine get_output(this,d)
class(vtkXMLPPolyDataReader),intent(in)::this
type(vtkPolyData),intent(inout)::d
call d%Delete()
if(c_associated(this%GetInternalHandle())) &
 call d%AdoptInternalHandle(c_pg_output(this%GetInternalHandle(),2_c_int))
end subroutine
end module
