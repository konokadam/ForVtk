! ForVtk-specific convenience module; not part of the native VTK API.
! Keeps UI selections separate from VTK reader, mapper and contour operations.
module ForVtk_viewer_selection_m
 implicit none
 private
 public :: ForVtk_viewer_selection, ForVtk_validate_viewer_selection
 type :: ForVtk_viewer_selection
  integer :: display_mode=1
  integer :: color_association=0
  integer :: color_index=-1
  logical :: contour_enabled=.false.
  integer :: contour_association=0
  integer :: contour_index=-1
 end type
contains
 pure subroutine ForVtk_validate_viewer_selection(s,npoint,ncell,ok)
  type(ForVtk_viewer_selection),intent(in) :: s
  integer,intent(in) :: npoint,ncell
  logical,intent(out) :: ok
  ok=.false.
  if(npoint<0.or.ncell<0) return
  if(s%display_mode<1.or.s%display_mode>3) return
  select case(s%color_association)
  case(0)
   ! Geometry-only rendering ignores the color index.
  case(1)
   if(s%color_index<0.or.s%color_index>=npoint) return
  case(2)
   if(s%color_index<0.or.s%color_index>=ncell) return
  case default
   return
  end select
  if(s%contour_enabled) then
   select case(s%contour_association)
   case(1)
    if(s%contour_index<0.or.s%contour_index>=npoint) return
   case(2)
    if(s%contour_index<0.or.s%contour_index>=ncell) return
   case default
    return
   end select
  endif
  ok=.true.
 end subroutine
end module
