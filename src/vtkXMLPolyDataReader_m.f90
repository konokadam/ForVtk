module vtkXMLPolyDataReader_m
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_poly_reader_file
use ForVtkObjectHandleABI_m, only: c_poly_reader_new
use ForVtkObjectHandleABI_m, only: c_poly_reader_output
use ForVtkObjectHandleABI_m, only: c_poly_reader_update
use vtkPolyData_m,only:vtkPolyData
use iso_c_binding,only:c_associated,c_null_char
implicit none
private
public :: vtkXMLPolyDataReader
type,extends(vtkObjectHandle)::vtkXMLPolyDataReader
contains
procedure :: New => new_obj
procedure :: SetFileName => set_file
procedure :: Update => update_obj
procedure :: GetOutput => get_output
end type
contains
subroutine new_obj(this)
class(vtkXMLPolyDataReader),intent(inout)::this
call this%AdoptInternalHandle(c_poly_reader_new())
end subroutine
subroutine set_file(this,name)
class(vtkXMLPolyDataReader),intent(inout)::this
character(*),intent(in)::name
if(c_associated(this%GetInternalHandle()))call c_poly_reader_file(this%GetInternalHandle(),trim(name)//c_null_char)
end subroutine
subroutine update_obj(this,ok)
class(vtkXMLPolyDataReader),intent(inout)::this
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle()))ok=c_poly_reader_update(this%GetInternalHandle())==1
end subroutine
subroutine get_output(this,p)
class(vtkXMLPolyDataReader),intent(in)::this
type(vtkPolyData),intent(inout)::p
call p%Delete()
if(c_associated(this%GetInternalHandle()))call p%AdoptInternalHandle(c_poly_reader_output(this%GetInternalHandle()))
end subroutine
end module
