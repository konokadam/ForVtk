! ForVtk-specific helper; not a native VTK class API.
! Test-only factory, not part of the production public API.
module ForVtkVectorFixture_m
use vtkDataArray_m,only:vtkDataArray
use vtk_vector_fixture_abi_m,only:c_make_velocity_array
implicit none
private
public::ForVtkMakeTestVelocityArray
contains
subroutine ForVtkMakeTestVelocityArray(a)
 type(vtkDataArray),intent(inout)::a
 call a%Delete()
 call a%AdoptInternalHandle(c_make_velocity_array())
end subroutine
end module
