! ForVtk convenience API; not an original VTK class or method.
module ForVtk_structured_reader_m
 use iso_c_binding, only: c_char,c_null_char,c_int,c_long_long
 use ForVtk_structured_format_m, only: ForVtk_detect_structured_format,ForVtk_FORMAT_UNKNOWN
 use vtk_precision_m, only: ip, id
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
  integer(id),intent(out) :: points,cells
  integer(c_long_long) :: native_points,native_cells
  integer(ip),intent(out) :: point_arrays,cell_arrays
  integer(c_int) :: native_pa,native_ca
  integer(c_int) :: fmt,rc
  points=0_id;cells=0_id;point_arrays=0_ip;cell_arrays=0_ip
  ok=.false.
  fmt=int(ForVtk_detect_structured_format(trim(path)),c_int)
  if(fmt==ForVtk_FORMAT_UNKNOWN.or.len_trim(path)==0) return
  native_points=0_c_long_long;native_cells=0_c_long_long
  native_pa=0_c_int;native_ca=0_c_int
  rc=native_probe(trim(path)//c_null_char,fmt,native_points,native_cells,native_pa,native_ca)
  points=int(native_points,id);cells=int(native_cells,id)
  point_arrays=int(native_pa,ip);cell_arrays=int(native_ca,ip)
  ok=(rc==1)
 end subroutine
end module
