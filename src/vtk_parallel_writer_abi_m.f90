module vtk_parallel_writer_abi_m
use iso_c_binding
implicit none
interface
function c_pw_new(k) bind(c,name='fv_pw_new') result(p)
import c_int,c_ptr
integer(c_int),value::k
type(c_ptr)::p
end function
subroutine c_pw_file(p,k,s) bind(c,name='fv_pw_file')
import c_ptr,c_int,c_char
type(c_ptr),value::p
integer(c_int),value::k
character(c_char),intent(in)::s(*)
end subroutine
subroutine c_pw_input(p,k,d) bind(c,name='fv_pw_input')
import c_ptr,c_int
type(c_ptr),value::p,d
integer(c_int),value::k
end subroutine
subroutine c_pw_pieces(p,k,n) bind(c,name='fv_pw_pieces')
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int),value::k,n
end subroutine
function c_pw_write(p,k) bind(c,name='fv_pw_write') result(ok)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int),value::k
integer(c_int)::ok
end function
subroutine c_pw_piece_files(p,k,a,b) bind(c,name='fv_pw_piece_files')
import c_ptr,c_int,c_char
type(c_ptr),value::p
integer(c_int),value::k
character(c_char),intent(in)::a(*),b(*)
end subroutine
end interface
end module
