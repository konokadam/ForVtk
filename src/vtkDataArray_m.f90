module vtkDataArray_m
use iso_c_binding, only:c_ptr,c_associated,c_long_long,c_double,c_int
use vtkObjectHandle_m, only:vtkObjectHandle
use vtk_generic_array_abi_m
implicit none
private
public :: vtkDataArray
type,extends(vtkObjectHandle)::vtkDataArray
contains
 procedure :: GetRange => da_range
 procedure :: GetNumberOfComponents => da_components
 procedure :: GetNumberOfTuples => da_tuples
 procedure, private :: da_component
 procedure, private :: da_component_default
 generic :: GetComponent => da_component, da_component_default
 procedure, private :: da_tuple3
 procedure, private :: da_tuple3_default
 generic :: GetTuple3 => da_tuple3, da_tuple3_default
end type
interface
    integer(c_int) function c_range(p, component, bounds) bind(C, name="fv_dataarray_get_range")
        import c_ptr, c_int, c_double
        type(c_ptr), value :: p
        integer(c_int), value :: component
        real(c_double), intent(out) :: bounds(2)
    end function
end interface
contains
subroutine da_range(this, bounds, component, ok)
    class(vtkDataArray), intent(in) :: this
    real(c_double), intent(out) :: bounds(2)
    integer, intent(in), optional :: component
    logical, intent(out), optional :: ok
    integer(c_int) :: c, status

    c = 0
    if (present(component)) c = int(component, c_int)
    bounds = 0.0_c_double
    status = c_range(this%GetInternalHandle(), c, bounds)
    if (present(ok)) then
        ok = status == 1
    else if (status /= 1) then
        error stop 'vtkDataArray GetRange: range unavailable'
    endif
end subroutine

function da_components(this) result(n)
 class(vtkDataArray),intent(in)::this
 integer::n
 n=-1
 if(c_associated(this%GetInternalHandle()))n=c_generic_components(this%GetInternalHandle())
end function
function da_tuples(this) result(n)
 class(vtkDataArray),intent(in)::this
 integer(c_long_long)::n
 n=-1_c_long_long
 if(c_associated(this%GetInternalHandle()))n=c_generic_tuples(this%GetInternalHandle())
end function
function da_component(this,i,j) result(v)
 class(vtkDataArray),intent(in)::this
 integer(c_long_long),intent(in)::i
 integer,intent(in)::j
 real(c_double)::v
 integer(c_int)::ok
 v=0._c_double
 if(.not.c_associated(this%GetInternalHandle()))error stop 'vtkDataArray: null handle'
 ok=c_generic_component(this%GetInternalHandle(),i,int(j,c_int),v)
 if(ok/=1)error stop 'vtkDataArray: invalid component index'
end function
function da_component_default(this,i,j) result(v)
 class(vtkDataArray),intent(in)::this
 integer,intent(in)::i,j
 real(c_double)::v
 v=this%da_component(int(i,c_long_long),j)
end function
subroutine da_tuple3(this,i,xyz)
 class(vtkDataArray),intent(in)::this
 integer(c_long_long),intent(in)::i
 real(c_double),intent(out)::xyz(3)
 integer::j
 if(this%GetNumberOfComponents()/=3)error stop 'vtkDataArray GetTuple3 requires 3 components'
 do j=0,2
  xyz(j+1)=this%GetComponent(i,j)
 enddo
end subroutine
subroutine da_tuple3_default(this,i,xyz)
 class(vtkDataArray),intent(in)::this
 integer,intent(in)::i
 real(c_double),intent(out)::xyz(3)
 call this%da_tuple3(int(i,c_long_long),xyz)
end subroutine
end module
