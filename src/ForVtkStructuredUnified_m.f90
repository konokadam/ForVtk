! ForVtk-specific convenience module, not an original VTK class or API.
module ForVtk_structured_unified_m
 use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
 implicit none
 private
 public :: ForVtk_render_structured_unified
 interface
  function native_unified(path,fmt,display,color_assoc,color_index,contour_on,contour_assoc, &
   contour_index,level,show_gui,points,cells) bind(c,name='ForVtk_render_structured_unified') result(status)
   import :: c_char,c_int,c_double,c_long_long
   character(kind=c_char),intent(in) :: path(*)
   integer(c_int),value :: fmt,display,color_assoc,color_index,contour_on,contour_assoc,contour_index,show_gui
   real(c_double),value :: level
   integer(c_long_long),intent(out) :: points,cells
   integer(c_int) :: status
  end function
 end interface
contains
 logical function ForVtk_render_structured_unified(path,fmt,display,color_assoc,color_index, &
  contour_on,contour_assoc,contour_index,level,show_gui,points,cells) result(ok)
  character(len=*),intent(in) :: path
  integer,intent(in) :: fmt,display,color_assoc,color_index,contour_assoc,contour_index
  logical,intent(in) :: contour_on,show_gui
  real(c_double),intent(in) :: level
  integer(c_long_long),intent(out) :: points,cells
  integer(c_int) :: status
  status=native_unified(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int), &
   int(color_assoc,c_int),int(color_index,c_int),merge(1_c_int,0_c_int,contour_on), &
   int(contour_assoc,c_int),int(contour_index,c_int),level,merge(1_c_int,0_c_int,show_gui),points,cells)
  ok=status/=0
 end function
end module
