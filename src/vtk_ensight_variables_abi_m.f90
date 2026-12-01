module vtk_ensight_variables_abi_m
 use iso_c_binding, only: c_ptr,c_int,c_double,c_char
 implicit none
 private
 public :: es_part_count,es_part_info,es_scalar
 interface
 function es_part_count(p) bind(c,name='fv_lc2_ensight_part_count') result(n)
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int)::n
 end function
 function es_part_info(p,i,np,nc,x0) bind(c,name='fv_lc2_ensight_part_info') result(ok)
 import c_ptr,c_int,c_double
 type(c_ptr),value::p
 integer(c_int),value::i
 integer(c_int),intent(out)::np,nc
 real(c_double),intent(out)::x0
 integer(c_int)::ok
 end function
 function es_scalar(p,i,assoc,name,tuple,value) bind(c,name='fv_lc2_ensight_scalar') result(ok)
 import c_ptr,c_int,c_char,c_double
 type(c_ptr),value::p
 integer(c_int),value::i,assoc,tuple
 character(c_char),intent(in)::name(*)
 real(c_double),intent(out)::value
 integer(c_int)::ok
 end function
 end interface
end module
