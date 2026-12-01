module vtk_ply_rgb_abi_m
use iso_c_binding
implicit none
private
public :: jd_ply_set_array,jd_ply_color_default,jd_poly_set_rgb,jd_poly_get_rgb
interface
subroutine jd_ply_set_array(p,name) bind(c,name='fv_jd_ply_set_array')
 import c_ptr,c_char
 type(c_ptr),value::p
 character(c_char),intent(in)::name(*)
end subroutine
subroutine jd_ply_color_default(p) bind(c,name='fv_jd_ply_color_default')
 import c_ptr
 type(c_ptr),value::p
end subroutine
function jd_poly_set_rgb(p,rgb,n) bind(c,name='fv_jd_poly_set_rgb') result(ok)
 import c_ptr,c_signed_char,c_int
 type(c_ptr),value::p
 integer(c_signed_char),intent(in)::rgb(*)
 integer(c_int),value::n
 integer(c_int)::ok
end function
function jd_poly_get_rgb(p,rgb,n) bind(c,name='fv_jd_poly_get_rgb') result(ok)
 import c_ptr,c_signed_char,c_int
 type(c_ptr),value::p
 integer(c_signed_char),intent(out)::rgb(*)
 integer(c_int),value::n
 integer(c_int)::ok
end function
end interface
end module
