module vtk_stl_abi_m
use iso_c_binding
implicit none
private
public :: stl_reader_new,stl_reader_file,stl_reader_update,stl_reader_output
public :: stl_writer_new,stl_writer_file,stl_writer_input,stl_writer_type,stl_writer_write
interface
function stl_reader_new() bind(c,name="fv_ib_stl_reader_new") result(p)
import c_ptr
type(c_ptr)::p
end function
subroutine stl_reader_file(p,s) bind(c,name="fv_ib_stl_reader_file")
import c_ptr,c_char
type(c_ptr),value::p
character(c_char),intent(in)::s(*)
end subroutine
function stl_reader_update(p) bind(c,name="fv_ib_stl_reader_update") result(n)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int)::n
end function
function stl_reader_output(p) bind(c,name="fv_ib_stl_reader_output") result(q)
import c_ptr
type(c_ptr),value::p
type(c_ptr)::q
end function
function stl_writer_new() bind(c,name="fv_ib_stl_writer_new") result(p)
import c_ptr
type(c_ptr)::p
end function
subroutine stl_writer_file(p,s) bind(c,name="fv_ib_stl_writer_file")
import c_ptr,c_char
type(c_ptr),value::p
character(c_char),intent(in)::s(*)
end subroutine
subroutine stl_writer_input(p,d) bind(c,name="fv_ib_stl_writer_input")
import c_ptr
type(c_ptr),value::p,d
end subroutine
subroutine stl_writer_type(p,b) bind(c,name="fv_ib_stl_writer_type")
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int),value::b
end subroutine
function stl_writer_write(p) bind(c,name="fv_ib_stl_writer_write") result(n)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int)::n
end function
end interface
end module
