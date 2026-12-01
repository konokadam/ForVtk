module vtk_obj_export_abi_m
use iso_c_binding, only: c_ptr,c_char,c_int
implicit none
private
public :: obj_export_new,obj_export_prefix,obj_export_input,obj_export_write
interface
 function obj_export_new() bind(c,name="ForVtkOBJExportState_New") result(p)
 import c_ptr
 type(c_ptr) :: p
 end function
 subroutine obj_export_prefix(p,s) bind(c,name="ForVtkOBJExportState_SetFilePrefix")
 import c_ptr,c_char
 type(c_ptr),value :: p
 character(c_char),intent(in) :: s(*)
 end subroutine
 function obj_export_input(p,q) bind(c,name="ForVtkOBJExportState_SetInputData") result(n)
 import c_ptr,c_int
 type(c_ptr),value :: p,q
 integer(c_int) :: n
 end function
 function obj_export_write(p) bind(c,name="ForVtkOBJExportState_Write") result(n)
 import c_ptr,c_int
 type(c_ptr),value :: p
 integer(c_int) :: n
 end function
end interface
end module
