module vtk_parallel_structured_abi_m
use iso_c_binding, only: c_ptr,c_int,c_char
implicit none
private
public :: c_ps_new,c_ps_file,c_ps_update,c_ps_output
interface
 function c_ps_new(k) bind(c,name='fv_ps_reader_new') result(p)
 import c_ptr,c_int
 integer(c_int),value::k
 type(c_ptr)::p
 end function
 subroutine c_ps_file(p,k,s) bind(c,name='fv_ps_reader_file')
 import c_ptr,c_int,c_char
 type(c_ptr),value::p
 integer(c_int),value::k
 character(c_char),intent(in)::s(*)
 end subroutine
 function c_ps_update(p,k) bind(c,name='fv_ps_reader_update') result(ok)
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int),value::k
 integer(c_int)::ok
 end function
 function c_ps_output(p,k) bind(c,name='fv_ps_reader_output') result(q)
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int),value::k
 type(c_ptr)::q
 end function
end interface
end module
