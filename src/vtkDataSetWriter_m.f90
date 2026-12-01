module vtkDataSetWriter_m
use iso_c_binding, only:c_associated,c_null_char,c_int
use vtkObjectHandle_m
use vtkUnstructuredGrid_m, only:vtkUnstructuredGrid
use vtkPolyData_m, only:vtkPolyData
use vtkStructuredGrid_m, only:vtkStructuredGrid
use vtk_legacy_abi_m
implicit none
private
public :: vtkDataSetWriter
type,extends(vtkObjectHandle)::vtkDataSetWriter
contains
procedure :: New => writer_new
procedure :: SetFileName => writer_file
procedure,private :: input_ug,input_pd,input_sg
generic :: SetInputData => input_ug,input_pd,input_sg
procedure :: SetFileTypeToASCII => writer_ascii
procedure :: SetFileTypeToBinary => writer_binary
procedure :: Write => writer_write
end type
contains
subroutine writer_new(this)
class(vtkDataSetWriter),intent(inout)::this
call this%AdoptInternalHandle(hb_writer_new())
end subroutine
subroutine writer_file(this,s)
class(vtkDataSetWriter),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle()))call hb_writer_file(this%GetInternalHandle(),trim(s)//c_null_char)
end subroutine
subroutine input_ug(this,g)
class(vtkDataSetWriter),intent(inout)::this
type(vtkUnstructuredGrid),intent(in)::g
if(c_associated(this%GetInternalHandle()).and.c_associated(g%GetInternalHandle())) &
 call hb_writer_input(this%GetInternalHandle(),g%GetInternalHandle(),1_c_int)
end subroutine
subroutine input_pd(this,g)
class(vtkDataSetWriter),intent(inout)::this
type(vtkPolyData),intent(in)::g
if(c_associated(this%GetInternalHandle()).and.c_associated(g%GetInternalHandle())) &
 call hb_writer_input(this%GetInternalHandle(),g%GetInternalHandle(),2_c_int)
end subroutine
subroutine input_sg(this,g)
class(vtkDataSetWriter),intent(inout)::this
type(vtkStructuredGrid),intent(in)::g
if(c_associated(this%GetInternalHandle()).and.c_associated(g%GetInternalHandle())) &
 call hb_writer_input(this%GetInternalHandle(),g%GetInternalHandle(),3_c_int)
end subroutine
subroutine writer_ascii(this)
class(vtkDataSetWriter),intent(inout)::this
if(c_associated(this%GetInternalHandle()))call hb_writer_type(this%GetInternalHandle(),0_c_int)
end subroutine
subroutine writer_binary(this)
class(vtkDataSetWriter),intent(inout)::this
if(c_associated(this%GetInternalHandle()))call hb_writer_type(this%GetInternalHandle(),1_c_int)
end subroutine
function writer_write(this) result(n)
class(vtkDataSetWriter),intent(inout)::this
integer::n
n=0
if(c_associated(this%GetInternalHandle()))n=hb_writer_write(this%GetInternalHandle())
end function
end module
