module vtk_obj_abi_m
use iso_c_binding, only: c_ptr, c_char, c_int
implicit none
private
public :: obj_reader_new, obj_reader_file, obj_reader_update, obj_reader_output
interface
 function obj_reader_new() bind(c,name="fv_kb_obj_reader_new") result(p)
 import c_ptr
 type(c_ptr) :: p
 end function
 subroutine obj_reader_file(p,s) bind(c,name="fv_kb_obj_reader_file")
 import c_ptr,c_char
 type(c_ptr),value :: p
 character(c_char),intent(in) :: s(*)
 end subroutine
 function obj_reader_update(p) bind(c,name="fv_kb_obj_reader_update") result(n)
 import c_ptr,c_int
 type(c_ptr),value :: p
 integer(c_int) :: n
 end function
 function obj_reader_output(p) bind(c,name="fv_kb_obj_reader_output") result(q)
 import c_ptr
 type(c_ptr),value :: p
 type(c_ptr) :: q
 end function
end interface
end module
