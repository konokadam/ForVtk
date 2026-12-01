module vtkXMLUnstructuredGridReader_m
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_reader_file
use ForVtkObjectHandleABI_m, only: c_reader_new
use ForVtkObjectHandleABI_m, only: c_reader_output
use ForVtkObjectHandleABI_m, only: c_reader_update
use vtkUnstructuredGrid_m,only:vtkUnstructuredGrid
use iso_c_binding,only:c_associated,c_null_char
implicit none
private
public :: vtkXMLUnstructuredGridReader
type,extends(vtkObjectHandle)::vtkXMLUnstructuredGridReader
contains
procedure :: New => reader_new
procedure :: SetFileName => reader_file
procedure :: Update => reader_update
procedure :: GetOutput => reader_output
end type
contains
subroutine reader_new(this)
class(vtkXMLUnstructuredGridReader),intent(inout)::this
call this%AdoptInternalHandle(c_reader_new())
end subroutine
subroutine reader_file(this,s)
class(vtkXMLUnstructuredGridReader),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle()))call c_reader_file(this%GetInternalHandle(),trim(s)//c_null_char)
end subroutine
subroutine reader_update(this,ok)
class(vtkXMLUnstructuredGridReader),intent(inout)::this
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle()))ok=c_reader_update(this%GetInternalHandle())==1
end subroutine
subroutine reader_output(this,g)
class(vtkXMLUnstructuredGridReader),intent(in)::this
type(vtkUnstructuredGrid),intent(inout)::g
call g%Delete()
if(c_associated(this%GetInternalHandle()))call g%AdoptInternalHandle(c_reader_output(this%GetInternalHandle()))
end subroutine
end module
