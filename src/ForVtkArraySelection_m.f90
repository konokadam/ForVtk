! ForVtk-specific convenience helpers (not native VTK APIs).
! Shared scalar range and zero-based index checks for Fortran viewers.
module ForVtk_array_selection_m
 use iso_fortran_env, only: int64
 use vtk_precision_m, only: rp
 use vtkDataArray_m, only: vtkDataArray
 implicit none
 private
 public :: ForVtk_valid_array_index, ForVtk_array_range
contains
 pure logical function ForVtk_valid_array_index(index,count)
  integer,intent(in) :: index,count
  ForVtk_valid_array_index=(index>=0.and.index<count)
 end function
 subroutine ForVtk_array_range(array,minimum,maximum)
  type(vtkDataArray),intent(in) :: array
  real(rp),intent(out) :: minimum,maximum
  integer(int64) :: k,n
  real(rp) :: value
  n=array%GetNumberOfTuples()
  if(n<1_int64) error stop 'ForVtk_array_range: empty array'
  if(array%GetNumberOfComponents()/=1) error stop 'ForVtk_array_range: scalar array required'
  minimum=huge(minimum)
  maximum=-huge(maximum)
  do k=0_int64,n-1_int64
   value=array%GetComponent(k,0)
   minimum=min(minimum,value)
   maximum=max(maximum,value)
  enddo
 end subroutine
end module
