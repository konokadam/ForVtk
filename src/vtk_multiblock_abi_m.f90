module vtk_multiblock_abi_m
use iso_c_binding
implicit none
interface
 function c_mb_get_typed(p,i,name) bind(c,name='fv_mb_get_typed') result(b)
 import c_ptr,c_long_long,c_char
 type(c_ptr),value::p
 integer(c_long_long),value::i
 character(c_char),intent(in)::name(*)
 type(c_ptr)::b
 end function
 function c_mb_new() bind(c,name='fv_mb_new') result(p)
 import c_ptr
 type(c_ptr)::p
 end function
 subroutine c_mb_resize(p,n) bind(c,name='fv_mb_resize')
 import c_ptr,c_long_long
 type(c_ptr),value::p
 integer(c_long_long),value::n
 end subroutine
 function c_mb_count(p) bind(c,name='fv_mb_count') result(n)
 import c_ptr,c_long_long
 type(c_ptr),value::p
 integer(c_long_long)::n
 end function
 function c_mb_set(p,i,b) bind(c,name='fv_mb_set') result(ok)
 import c_ptr,c_long_long,c_int
 type(c_ptr),value::p,b
 integer(c_long_long),value::i
 integer(c_int)::ok
 end function
 function c_mb_get(p,i) bind(c,name='fv_mb_get') result(b)
 import c_ptr,c_long_long
 type(c_ptr),value::p
 integer(c_long_long),value::i
 type(c_ptr)::b
 end function
 function c_mb_type(p,i) bind(c,name='fv_mb_type') result(k)
 import c_ptr,c_long_long,c_int
 type(c_ptr),value::p
 integer(c_long_long),value::i
 integer(c_int)::k
 end function
 function c_mb_name(p,i,s) bind(c,name='fv_mb_name') result(ok)
 import c_ptr,c_long_long,c_char,c_int
 type(c_ptr),value::p
 integer(c_long_long),value::i
 character(c_char),intent(in)::s(*)
 integer(c_int)::ok
 end function
 function c_mb_get_name(p,i,s,cap) bind(c,name='fv_mb_get_name') result(ok)
 import c_ptr,c_long_long,c_char,c_int
 type(c_ptr),value::p
 integer(c_long_long),value::i
 character(c_char),intent(out)::s(*)
 integer(c_int),value::cap
 integer(c_int)::ok
 end function
 function c_mr_new() bind(c,name='fv_mb_reader_new') result(p)
 import c_ptr
 type(c_ptr)::p
 end function
 subroutine c_mr_file(p,s) bind(c,name='fv_mb_reader_file')
 import c_ptr,c_char
 type(c_ptr),value::p
 character(c_char),intent(in)::s(*)
 end subroutine
 function c_mr_update(p) bind(c,name='fv_mb_reader_update') result(ok)
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int)::ok
 end function
 function c_mr_output(p) bind(c,name='fv_mb_reader_output') result(q)
 import c_ptr
 type(c_ptr),value::p
 type(c_ptr)::q
 end function
 function c_mw_new() bind(c,name='fv_mb_writer_new') result(p)
 import c_ptr
 type(c_ptr)::p
 end function
 subroutine c_mw_file(p,s) bind(c,name='fv_mb_writer_file')
 import c_ptr,c_char
 type(c_ptr),value::p
 character(c_char),intent(in)::s(*)
 end subroutine
 subroutine c_mw_input(p,q) bind(c,name='fv_mb_writer_input')
 import c_ptr
 type(c_ptr),value::p,q
 end subroutine
 function c_mw_write(p) bind(c,name='fv_mb_writer_write') result(ok)
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int)::ok
 end function
end interface
end module vtk_multiblock_abi_m
