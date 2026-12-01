module vtkXMLPolyDataWriter_m
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_poly_writer_file
use ForVtkObjectHandleABI_m, only: c_poly_writer_input
use ForVtkObjectHandleABI_m, only: c_poly_writer_new
use ForVtkObjectHandleABI_m, only: c_poly_writer_write
use vtkPolyData_m,only:vtkPolyData
use iso_c_binding,only:c_associated,c_null_char
implicit none
private
public :: vtkXMLPolyDataWriter
type,extends(vtkObjectHandle)::vtkXMLPolyDataWriter
contains
procedure :: New => new_obj
procedure :: SetFileName => set_file
procedure :: SetInputData => set_input
procedure :: Write => write_obj
end type
contains
subroutine new_obj(this)
class(vtkXMLPolyDataWriter),intent(inout)::this
call this%AdoptInternalHandle(c_poly_writer_new())
end subroutine
subroutine set_file(this,name)
class(vtkXMLPolyDataWriter),intent(inout)::this
character(*),intent(in)::name
if(c_associated(this%GetInternalHandle()))call c_poly_writer_file(this%GetInternalHandle(),trim(name)//c_null_char)
end subroutine
subroutine set_input(this,p)
class(vtkXMLPolyDataWriter),intent(inout)::this
type(vtkPolyData),intent(in)::p
if(c_associated(this%GetInternalHandle()).and.c_associated(p%GetInternalHandle())) &
 call c_poly_writer_input(this%GetInternalHandle(),p%GetInternalHandle())
end subroutine
function write_obj(this) result(ok)
class(vtkXMLPolyDataWriter),intent(inout)::this
integer::ok
ok=0
if(c_associated(this%GetInternalHandle()))ok=c_poly_writer_write(this%GetInternalHandle())
end function
end module
