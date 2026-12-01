! ForVtk convenience API; not an original VTK class or method.
module ForVtk_structured_reader_m
 use iso_c_binding, only: c_char,c_null_char,c_int,c_long_long
 use ForVtk_structured_format_m, only: ForVtk_detect_structured_format,ForVtk_FORMAT_UNKNOWN
 implicit none
 private
 public :: ForVtk_probe_structured_dataset
 interface
  integer(c_int) function native_probe(path,fmt,points,cells,pa,ca) bind(C,name='ForVtk_probe_structured_file')
   import :: c_char,c_int,c_long_long
   character(c_char),intent(in) :: path(*)
   integer(c_int),value :: fmt
   integer(c_long_long),intent(out) :: points,cells
   integer(c_int),intent(out) :: pa,ca
  end function
 end interface
contains
 subroutine ForVtk_probe_structured_dataset(path,ok,points,cells,point_arrays,cell_arrays)
  character(*),intent(in) :: path
  logical,intent(out) :: ok
  integer(c_long_long),intent(out) :: points,cells
  integer(c_int),intent(out) :: point_arrays,cell_arrays
  integer(c_int) :: fmt,rc
  points=0_c_long_long;cells=0_c_long_long;point_arrays=0;cell_arrays=0
  ok=.false.
  fmt=int(ForVtk_detect_structured_format(trim(path)),c_int)
  if(fmt==ForVtk_FORMAT_UNKNOWN.or.len_trim(path)==0) return
  rc=native_probe(trim(path)//c_null_char,fmt,points,cells,point_arrays,cell_arrays)
  ok=(rc==1)
 end subroutine
end module
