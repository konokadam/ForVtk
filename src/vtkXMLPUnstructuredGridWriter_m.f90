module vtkXMLPUnstructuredGridWriter_m
use vtkObjectHandle_m, only:vtkObjectHandle
use vtkUnstructuredGrid_m, only:vtkUnstructuredGrid
use vtk_parallel_writer_abi_m
use iso_c_binding, only:c_associated,c_null_char,c_int
use vtk_precision_m, only: ip
implicit none
private
public::vtkXMLPUnstructuredGridWriter
type,extends(vtkObjectHandle)::vtkXMLPUnstructuredGridWriter
contains
procedure::New=>new_obj
procedure::SetFileName=>set_file
procedure::SetInputData=>set_input
procedure::SetNumberOfPieces=>set_pieces
procedure::SetInputPieceFiles=>set_piece_files
procedure::Write=>write_obj
end type
contains
subroutine new_obj(this)
class(vtkXMLPUnstructuredGridWriter),intent(inout)::this
call this%Delete()
call this%AdoptInternalHandle(c_pw_new(1_c_int))
end subroutine
subroutine set_file(this,s)
class(vtkXMLPUnstructuredGridWriter),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle())) &
 call c_pw_file(this%GetInternalHandle(),1_c_int,trim(s)//c_null_char)
end subroutine
subroutine set_input(this,d)
class(vtkXMLPUnstructuredGridWriter),intent(inout)::this
type(vtkUnstructuredGrid),intent(in)::d
if(c_associated(this%GetInternalHandle()).and.c_associated(d%GetInternalHandle())) &
 call c_pw_input(this%GetInternalHandle(),1_c_int,d%GetInternalHandle())
end subroutine
subroutine set_pieces(this,n)
class(vtkXMLPUnstructuredGridWriter),intent(inout)::this
integer(ip),intent(in)::n
if(c_associated(this%GetInternalHandle())) &
 call c_pw_pieces(this%GetInternalHandle(),1_c_int,int(n,c_int))
end subroutine
subroutine set_piece_files(this,filename0,filename1)
class(vtkXMLPUnstructuredGridWriter),intent(inout)::this
character(*),intent(in)::filename0,filename1
if(c_associated(this%GetInternalHandle())) &
 call c_pw_piece_files(this%GetInternalHandle(),1_c_int, &
 trim(filename0)//c_null_char,trim(filename1)//c_null_char)
end subroutine
function write_obj(this) result(ok)
class(vtkXMLPUnstructuredGridWriter),intent(inout)::this
integer(ip)::ok
ok=0_ip
if(c_associated(this%GetInternalHandle())) &
 ok=int(c_pw_write(this%GetInternalHandle(),1_c_int),ip)
end function
end module
