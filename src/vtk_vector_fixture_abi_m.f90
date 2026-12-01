module vtk_vector_fixture_abi_m
use iso_c_binding,only:c_ptr
implicit none
private
public::c_make_velocity_array
interface
 function c_make_velocity_array() bind(c,name='fv_ld3_make_velocity_array') result(p)
 import c_ptr
 type(c_ptr)::p
 end function
end interface
end module
