module vtkDataArray_m
use iso_c_binding, only:c_ptr,c_associated,c_long_long,c_double,c_int
use vtkObjectHandle_m, only:vtkObjectHandle
use vtk_generic_array_abi_m
use vtk_precision_m, only: rp, ip, id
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
    real(rp), intent(out) :: bounds(2)
    integer(ip), intent(in), optional :: component
    logical, intent(out), optional :: ok
    integer(c_int) :: c, status
    real(c_double) :: native_bounds(2)

    c = 0
    if (present(component)) c = int(component, c_int)
    bounds = 0.0_rp
    native_bounds = 0.0_c_double
    status = c_range(this%GetInternalHandle(), c, native_bounds)
    if (status == 1) bounds = real(native_bounds, rp)
    if (present(ok)) then
        ok = status == 1
    else if (status /= 1) then
        error stop 'vtkDataArray GetRange: range unavailable'
    endif
end subroutine

function da_components(this) result(n)
 class(vtkDataArray),intent(in)::this
 integer(ip)::n
 n=-1
 if(c_associated(this%GetInternalHandle()))n=int(c_generic_components(this%GetInternalHandle()),ip)
end function
function da_tuples(this) result(n)
 class(vtkDataArray),intent(in)::this
 integer(id)::n
 n=-1_id
 if(c_associated(this%GetInternalHandle()))n=int(c_generic_tuples(this%GetInternalHandle()),id)
end function
function da_component(this,i,j) result(v)
 class(vtkDataArray),intent(in)::this
 integer(id),intent(in)::i
 integer(ip),intent(in)::j
 real(rp)::v
 integer(c_int)::ok
 real(c_double) :: native_value
 v=0._rp
 if(.not.c_associated(this%GetInternalHandle()))error stop 'vtkDataArray: null handle'
 ok=c_generic_component(this%GetInternalHandle(),int(i,c_long_long),int(j,c_int),native_value)
 if(ok/=1)error stop 'vtkDataArray: invalid component index'
 v = real(native_value, rp)
end function
function da_component_default(this,i,j) result(v)
 class(vtkDataArray),intent(in)::this
 integer(ip),intent(in)::i,j
 real(rp)::v
 v=this%da_component(int(i,id),j)
end function
subroutine da_tuple3(this,i,xyz)
 class(vtkDataArray),intent(in)::this
 integer(id),intent(in)::i
 real(rp),intent(out)::xyz(3)
 integer(ip)::j
 if(this%GetNumberOfComponents()/=3)error stop 'vtkDataArray GetTuple3 requires 3 components'
 do j=0,2
  xyz(j+1)=this%GetComponent(i,j)
 enddo
end subroutine
subroutine da_tuple3_default(this,i,xyz)
 class(vtkDataArray),intent(in)::this
 integer(ip),intent(in)::i
 real(rp),intent(out)::xyz(3)
 call this%da_tuple3(int(i,id),xyz)
end subroutine
end module
