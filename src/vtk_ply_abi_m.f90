module vtk_ply_abi_m
use iso_c_binding
implicit none
private
public :: ply_reader_new,ply_reader_file,ply_reader_update,ply_reader_output
public :: ply_writer_new,ply_writer_file,ply_writer_input,ply_writer_type,ply_writer_write
interface
function ply_reader_new() bind(c,name="fv_jb_ply_reader_new") result(p)
import c_ptr
type(c_ptr)::p
end function
subroutine ply_reader_file(p,s) bind(c,name="fv_jb_ply_reader_file")
import c_ptr,c_char
type(c_ptr),value::p
character(c_char),intent(in)::s(*)
end subroutine
function ply_reader_update(p) bind(c,name="fv_jb_ply_reader_update") result(n)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int)::n
end function
function ply_reader_output(p) bind(c,name="fv_jb_ply_reader_output") result(q)
import c_ptr
type(c_ptr),value::p
type(c_ptr)::q
end function
function ply_writer_new() bind(c,name="fv_jb_ply_writer_new") result(p)
import c_ptr
type(c_ptr)::p
end function
subroutine ply_writer_file(p,s) bind(c,name="fv_jb_ply_writer_file")
import c_ptr,c_char
type(c_ptr),value::p
character(c_char),intent(in)::s(*)
end subroutine
subroutine ply_writer_input(p,d) bind(c,name="fv_jb_ply_writer_input")
import c_ptr
type(c_ptr),value::p,d
end subroutine
subroutine ply_writer_type(p,b) bind(c,name="fv_jb_ply_writer_type")
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int),value::b
end subroutine
function ply_writer_write(p) bind(c,name="fv_jb_ply_writer_write") result(n)
import c_ptr,c_int
type(c_ptr),value::p
integer(c_int)::n
end function
end interface
end module
