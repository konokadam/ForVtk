module vtk_legacy_abi_m
use iso_c_binding
implicit none
private
public :: hb_reader_new,hb_reader_file,hb_reader_update,hb_reader_type,hb_reader_output
public :: hb_writer_new,hb_writer_file,hb_writer_input,hb_writer_type,hb_writer_write
interface
function hb_reader_new() bind(c,name="fv_hb_reader_new") result(p)
import c_ptr
type(c_ptr)::p
end function
subroutine hb_reader_file(p,s) bind(c,name="fv_hb_reader_file")
import c_ptr,c_char
type(c_ptr),value::p
character(c_char),intent(in)::s(*)
end subroutine
function hb_reader_update(p) bind(c,name="fv_hb_reader_update") result(n)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int)::n
end function
function hb_reader_type(p) bind(c,name="fv_hb_reader_type") result(n)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int)::n
end function
function hb_reader_output(p,k) bind(c,name="fv_hb_reader_output") result(q)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int),value::k
type(c_ptr)::q
end function
function hb_writer_new() bind(c,name="fv_hb_writer_new") result(p)
import c_ptr
type(c_ptr)::p
end function
subroutine hb_writer_file(p,s) bind(c,name="fv_hb_writer_file")
import c_ptr,c_char
type(c_ptr),value::p
character(c_char),intent(in)::s(*)
end subroutine
subroutine hb_writer_input(p,d,k) bind(c,name="fv_hb_writer_input")
import c_ptr,c_int
type(c_ptr),value::p,d
integer(c_int),value::k
end subroutine
subroutine hb_writer_type(p,b) bind(c,name="fv_hb_writer_type")
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int),value::b
end subroutine
function hb_writer_write(p) bind(c,name="fv_hb_writer_write") result(n)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int)::n
end function
end interface
end module
