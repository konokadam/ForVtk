! ForVtk-specific convenience module, not a native VTK class.
module ForVtk_structured_contour_m
 use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
 use vtk_precision_m, only: rp, ip, id
 implicit none
 private
 public :: ForVtk_render_structured_contour
 interface
  function native_contour(path,fmt,association,index,level,show_gui,points,cells) &
   bind(c,name='ForVtk_render_structured_contour') result(status)
   import :: c_char,c_int,c_double,c_long_long
   character(kind=c_char),intent(in) :: path(*)
   integer(c_int),value :: fmt,association,index,show_gui
   real(c_double),value :: level
   integer(c_long_long),intent(out) :: points,cells
   integer(c_int) :: status
  end function
 end interface
contains
 logical function ForVtk_render_structured_contour(path,fmt,association,index,level,show_gui,points,cells) result(ok)
  character(len=*),intent(in) :: path
  integer(ip),intent(in) :: fmt,association,index
  real(rp),intent(in) :: level
  logical,intent(in) :: show_gui
  integer(id),intent(out) :: points,cells
  integer(c_long_long) :: native_points,native_cells
  integer(c_int) :: status
  native_points=0_c_long_long;native_cells=0_c_long_long
  status=native_contour(trim(path)//c_null_char,int(fmt,c_int),int(association,c_int), &
   int(index,c_int),real(level,c_double),merge(1_c_int,0_c_int,show_gui),native_points,native_cells)
  points=int(native_points,id);cells=int(native_cells,id)
  ok=status/=0
 end function
end module
