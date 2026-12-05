! ForVtk-specific convenience module, not a native VTK API.
module ForVtk_structured_contour_visual_m
 use iso_c_binding, only: c_char,c_int,c_double,c_long_long,c_null_char
 use vtk_precision_m, only: rp, ip, id
 implicit none
 private
 public :: ForVtk_render_structured_contour_visual
 interface
  function native_visual(path,fmt,display,color_assoc,color_index,contour_on,contour_assoc, &
   contour_index,levels,nlevels,show_gui,contour_visible,scalarbar_visible,rgb,line_width,points,cells) &
   bind(c,name='ForVtk_render_structured_contour_visual') result(status)
   import :: c_char,c_int,c_double,c_long_long
   character(kind=c_char),intent(in) :: path(*)
   integer(c_int),value :: fmt,display,color_assoc,color_index,contour_on,contour_assoc,contour_index
   real(c_double),intent(in) :: levels(*)
   integer(c_int),value :: nlevels,show_gui,contour_visible,scalarbar_visible
   real(c_double),intent(in) :: rgb(*)
   real(c_double),value :: line_width
   integer(c_long_long),intent(out) :: points,cells
   integer(c_int) :: status
  end function
 end interface
contains
 logical function ForVtk_render_structured_contour_visual(path,fmt,display,color_assoc,color_index, &
  contour_on,contour_assoc,contour_index,levels,show_gui,contour_visible,scalarbar_visible,rgb,line_width,points,cells) result(ok)
  character(*),intent(in) :: path
  integer(ip),intent(in) :: fmt,display,color_assoc,color_index,contour_assoc,contour_index
  logical,intent(in) :: contour_on,show_gui,contour_visible,scalarbar_visible
  real(rp),intent(in) :: levels(:),rgb(3),line_width
  integer(id),intent(out) :: points,cells
  integer(c_long_long) :: native_points,native_cells
  integer(c_int) :: status
  points=0_id;cells=0_id
  if(contour_on.and.(size(levels)<1.or.size(levels)>32))then
   ok=.false.;return
  endif
  native_points=0_c_long_long;native_cells=0_c_long_long
  status=native_visual(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int), &
   int(color_assoc,c_int),int(color_index,c_int),merge(1_c_int,0_c_int,contour_on), &
   int(contour_assoc,c_int),int(contour_index,c_int),real(levels,c_double),int(size(levels),c_int), &
   merge(1_c_int,0_c_int,show_gui),merge(1_c_int,0_c_int,contour_visible), &
   merge(1_c_int,0_c_int,scalarbar_visible),real(rgb,c_double),real(line_width,c_double),native_points,native_cells)
  points=int(native_points,id);cells=int(native_cells,id)
  ok=status/=0
 end function
end module
