module vtkXMLUnstructuredGridWriter_m
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_writer_file
use ForVtkObjectHandleABI_m, only: c_writer_input
use ForVtkObjectHandleABI_m, only: c_writer_new
use ForVtkObjectHandleABI_m, only: c_writer_write
use vtkUnstructuredGrid_m,only:vtkUnstructuredGrid
use iso_c_binding,only:c_associated,c_null_char
implicit none
private
public :: vtkXMLUnstructuredGridWriter
type,extends(vtkObjectHandle)::vtkXMLUnstructuredGridWriter
contains
procedure :: New => writer_new
procedure :: SetFileName => writer_file
procedure :: SetInputData => writer_input
procedure :: Write => writer_write
end type
contains
subroutine writer_new(this)
class(vtkXMLUnstructuredGridWriter),intent(inout)::this
call this%AdoptInternalHandle(c_writer_new())
end subroutine
subroutine writer_file(this,s)
class(vtkXMLUnstructuredGridWriter),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle()))call c_writer_file(this%GetInternalHandle(),trim(s)//c_null_char)
end subroutine
subroutine writer_input(this,g)
class(vtkXMLUnstructuredGridWriter),intent(inout)::this
type(vtkUnstructuredGrid),intent(in)::g
if(c_associated(this%GetInternalHandle()).and. &
        & c_associated(g%GetInternalHandle()))call c_writer_input(this%GetInternalHandle(),g%GetInternalHandle())
end subroutine
function writer_write(this) result(ok)
class(vtkXMLUnstructuredGridWriter),intent(inout)::this
integer::ok
ok=0
if(c_associated(this%GetInternalHandle()))ok=c_writer_write(this%GetInternalHandle())
end function
end module
