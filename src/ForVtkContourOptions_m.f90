! ForVtk-specific convenience helpers (not native VTK API).
module ForVtk_contour_options_m
 use iso_fortran_env, only: real64
 use, intrinsic :: ieee_arithmetic, only: ieee_is_finite
 implicit none
 private
 public :: ForVtk_valid_contour_association, ForVtk_parse_contour_level
contains
 pure logical function ForVtk_valid_contour_association(association)
  integer,intent(in) :: association
  ForVtk_valid_contour_association=(association==1.or.association==2)
 end function
 subroutine ForVtk_parse_contour_level(text,lo,hi,level,ok)
  character(*),intent(in) :: text
  real(real64),intent(in) :: lo,hi
  real(real64),intent(out) :: level
  logical,intent(out) :: ok
  integer :: ios
  level=0.0_real64
  ok=.false.
  if(.not.ieee_is_finite(lo).or..not.ieee_is_finite(hi)) return
  if(lo>=hi) return
  level=lo+0.5_real64*(hi-lo)
  if(len_trim(text)>0) then
   read(text,*,iostat=ios) level
   if(ios/=0) return
  endif
  if(.not.ieee_is_finite(level)) return
  ok=(level>=lo.and.level<=hi)
 end subroutine
end module
