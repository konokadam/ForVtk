module vtk_parallel_structured_writer_abi_m
use iso_c_binding
implicit none
private
public :: c_psw_new,c_psw_file,c_psw_input,c_psw_pieces,c_psw_write
interface
 function c_psw_new(k) bind(c,name='fv_psw_new') result(p)
 import c_int,c_ptr
 integer(c_int),value::k
 type(c_ptr)::p
 end function
 subroutine c_psw_file(p,k,s) bind(c,name='fv_psw_file')
 import c_ptr,c_int,c_char
 type(c_ptr),value::p
 integer(c_int),value::k
 character(c_char),intent(in)::s(*)
 end subroutine
 subroutine c_psw_input(p,k,d) bind(c,name='fv_psw_input')
 import c_ptr,c_int
 type(c_ptr),value::p,d
 integer(c_int),value::k
 end subroutine
 subroutine c_psw_pieces(p,k,n) bind(c,name='fv_psw_pieces')
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int),value::k,n
 end subroutine
 function c_psw_write(p,k) bind(c,name='fv_psw_write') result(ok)
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int),value::k
 integer(c_int)::ok
 end function
end interface
end module
