module vtkPLYWriter_m
use iso_c_binding, only:c_associated,c_null_char,c_int
use vtkObjectHandle_m
use vtkPolyData_m, only:vtkPolyData
use vtk_ply_abi_m
implicit none
private
public :: vtkPLYWriter
type,extends(vtkObjectHandle)::vtkPLYWriter
contains
procedure :: New => writer_new
procedure :: SetFileName => writer_file
procedure :: SetInputData => writer_input
procedure :: SetFileTypeToASCII => writer_ascii
procedure :: SetFileTypeToBinary => writer_binary
procedure :: Write => writer_write
end type
contains
subroutine writer_new(this)
class(vtkPLYWriter),intent(inout)::this
call this%AdoptInternalHandle(ply_writer_new())
end subroutine
subroutine writer_file(this,s)
class(vtkPLYWriter),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle()))call ply_writer_file(this%GetInternalHandle(),trim(s)//c_null_char)
end subroutine
subroutine writer_input(this,g)
class(vtkPLYWriter),intent(inout)::this
type(vtkPolyData),intent(in)::g
if(c_associated(this%GetInternalHandle()).and.c_associated(g%GetInternalHandle())) &
 call ply_writer_input(this%GetInternalHandle(),g%GetInternalHandle())
end subroutine
subroutine writer_ascii(this)
class(vtkPLYWriter),intent(inout)::this
if(c_associated(this%GetInternalHandle()))call ply_writer_type(this%GetInternalHandle(),0_c_int)
end subroutine
subroutine writer_binary(this)
class(vtkPLYWriter),intent(inout)::this
if(c_associated(this%GetInternalHandle()))call ply_writer_type(this%GetInternalHandle(),1_c_int)
end subroutine
function writer_write(this) result(n)
class(vtkPLYWriter),intent(inout)::this
integer::n
n=0
if(c_associated(this%GetInternalHandle()))n=ply_writer_write(this%GetInternalHandle())
end function
end module
