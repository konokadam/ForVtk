! ForVtk-specific scalar-coloring convenience helpers; not native VTK API.
module ForVtk_scalar_range_m
 use iso_fortran_env, only: real64
 use, intrinsic :: ieee_arithmetic, only: ieee_is_finite
 implicit none
 private
 public :: ForVtk_prepare_scalar_range, ForVtk_valid_color_association
contains
 pure logical function ForVtk_valid_color_association(association)
  integer, intent(in) :: association
  ForVtk_valid_color_association = association>=0 .and. association<=2
 end function
 pure subroutine ForVtk_prepare_scalar_range(input_lo,input_hi,output_lo,output_hi,ok)
  real(real64), intent(in) :: input_lo,input_hi
  real(real64), intent(out) :: output_lo,output_hi
  logical, intent(out) :: ok
  real(real64) :: delta
  output_lo=0.0_real64
  output_hi=0.0_real64
  ok=.false.
  if (.not.ieee_is_finite(input_lo) .or. .not.ieee_is_finite(input_hi)) return
  if (input_lo>input_hi) return
  output_lo=input_lo
  output_hi=input_hi
  if (input_lo==input_hi) then
   delta=max(abs(input_lo)*1.0e-6_real64,1.0e-6_real64)
   output_lo=input_lo-delta
   output_hi=input_hi+delta
  endif
  ok=ieee_is_finite(output_lo) .and. ieee_is_finite(output_hi) .and. output_lo<output_hi
 end subroutine
end module
