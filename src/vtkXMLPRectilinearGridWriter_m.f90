module vtkXMLPRectilinearGridWriter_m
use vtkObjectHandle_m, only:vtkObjectHandle
use vtkRectilinearGrid_m, only:vtkRectilinearGrid
use vtk_parallel_structured_writer_abi_m
use iso_c_binding, only:c_associated,c_null_char,c_int
use vtk_precision_m, only: ip
implicit none
private
public::vtkXMLPRectilinearGridWriter
type,extends(vtkObjectHandle)::vtkXMLPRectilinearGridWriter
contains
procedure::New=>new_obj
procedure::SetFileName=>set_file
procedure::SetInputData=>set_input
procedure::SetNumberOfPieces=>set_pieces
procedure::Write=>write_obj
end type
contains
subroutine new_obj(this)
class(vtkXMLPRectilinearGridWriter),intent(inout)::this
call this%Delete()
call this%AdoptInternalHandle(c_psw_new(2_c_int))
end subroutine
subroutine set_file(this,s)
class(vtkXMLPRectilinearGridWriter),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle())) &
 call c_psw_file(this%GetInternalHandle(),2_c_int,trim(s)//c_null_char)
end subroutine
subroutine set_input(this,d)
class(vtkXMLPRectilinearGridWriter),intent(inout)::this
type(vtkRectilinearGrid),intent(in)::d
if(c_associated(this%GetInternalHandle()).and.c_associated(d%GetInternalHandle())) &
 call c_psw_input(this%GetInternalHandle(),2_c_int,d%GetInternalHandle())
end subroutine
subroutine set_pieces(this,n)
class(vtkXMLPRectilinearGridWriter),intent(inout)::this
integer(ip),intent(in)::n
if(c_associated(this%GetInternalHandle())) &
 call c_psw_pieces(this%GetInternalHandle(),2_c_int,int(n,c_int))
end subroutine
function write_obj(this) result(ok)
class(vtkXMLPRectilinearGridWriter),intent(inout)::this
integer(ip)::ok
ok=0_ip
if(c_associated(this%GetInternalHandle())) &
 ok=int(c_psw_write(this%GetInternalHandle(),2_c_int),ip)
end function
end module
