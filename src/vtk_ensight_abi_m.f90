module vtk_ensight_abi_m
use iso_c_binding, only: c_ptr,c_char,c_int
implicit none
private
public :: es_new,es_case,es_update,es_output,es_geometry
interface
 function es_new() bind(c,name="fv_lb_ensight_new") result(p)
 import c_ptr
 type(c_ptr)::p
 end function
 subroutine es_case(p,s) bind(c,name="fv_lb_ensight_case")
 import c_ptr,c_char
 type(c_ptr),value::p
 character(c_char),intent(in)::s(*)
 end subroutine
 function es_update(p) bind(c,name="fv_lb_ensight_update") result(ok)
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int)::ok
 end function
 function es_output(p) bind(c,name="fv_lb_ensight_output") result(q)
 import c_ptr
 type(c_ptr),value::p
 type(c_ptr)::q
 end function
 subroutine es_geometry(p,np,nc) bind(c,name="fv_lb_ensight_geometry")
 import c_ptr,c_int
 type(c_ptr),value::p
 integer(c_int),intent(out)::np,nc
 end subroutine
end interface
end module
