! ForVtk-specific multi-contour convenience extension; not a native VTK API.
module ForVtk_structured_multicontour_m
 use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
 use vtk_precision_m, only: rp, ip, id
 implicit none
 private
 public :: ForVtk_render_structured_multicontour
 interface
  function native_multicontour(path,fmt,display,color_assoc,color_index,contour_on,contour_assoc, &
   contour_index,levels,nlevels,show_gui,points,cells) bind(c,name='ForVtk_render_structured_multicontour') result(status)
   import :: c_char,c_int,c_double,c_long_long
   character(kind=c_char),intent(in) :: path(*)
   integer(c_int),value :: fmt,display,color_assoc,color_index,contour_on,contour_assoc,contour_index,nlevels,show_gui
   real(c_double),intent(in) :: levels(*)
   integer(c_long_long),intent(out) :: points,cells
   integer(c_int) :: status
  end function
 end interface
contains
 logical function ForVtk_render_structured_multicontour(path,fmt,display,color_assoc,color_index, &
  contour_on,contour_assoc,contour_index,levels,show_gui,points,cells) result(ok)
  character(len=*),intent(in) :: path
  integer(ip),intent(in) :: fmt,display,color_assoc,color_index,contour_assoc,contour_index
  logical,intent(in) :: contour_on,show_gui
  real(rp),intent(in) :: levels(:)
  integer(id),intent(out) :: points,cells
  integer(c_long_long) :: native_points,native_cells
  integer(c_int) :: status
  points=0_id;cells=0_id
  if(contour_on.and.(size(levels)<1.or.size(levels)>32))then
   ok=.false.;return
  endif
  native_points=0_c_long_long;native_cells=0_c_long_long
  status=native_multicontour(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int), &
   int(color_assoc,c_int),int(color_index,c_int),merge(1_c_int,0_c_int,contour_on), &
   int(contour_assoc,c_int),int(contour_index,c_int),real(levels,c_double),int(size(levels),c_int), &
   merge(1_c_int,0_c_int,show_gui),native_points,native_cells)
  points=int(native_points,id);cells=int(native_cells,id)
  ok=status/=0
 end function
end module
