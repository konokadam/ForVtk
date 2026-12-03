module vtkPoints_m
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_points_count
use ForVtkObjectHandleABI_m, only: c_points_get
use ForVtkObjectHandleABI_m, only: c_points_insert
use ForVtkObjectHandleABI_m, only: c_points_new
use ForVtkObjectHandleABI_m, only: c_points_set
use iso_c_binding,only:c_associated,c_double,c_long_long,c_ptr,c_int
use vtk_precision_m, only: ip
implicit none
private
public :: vtkPoints
type,extends(vtkObjectHandle)::vtkPoints
contains
procedure :: New => points_new
procedure :: InsertNextPoint => points_insert
procedure :: GetPoint => points_get
procedure :: SetPoint => points_set
procedure :: GetNumberOfPoints => points_count
procedure :: GetDataType => points_data_type
end type
interface
    function points_data_type_c(p) bind(c,name="vtkPoints_GetDataType") result(v)
        import c_ptr, c_int
        type(c_ptr), value :: p
        integer(c_int) :: v
    end function
end interface
contains
subroutine points_new(this)
class(vtkPoints),intent(inout)::this
call this%AdoptInternalHandle(c_points_new())
end subroutine
function points_insert(this,x) result(i)
class(vtkPoints),intent(inout)::this
real(c_double),intent(in)::x(3)
integer(c_long_long)::i
i=-1
if(c_associated(this%GetInternalHandle()))i=c_points_insert(this%GetInternalHandle(),x)
end function
subroutine points_get(this,i,x,ok)
class(vtkPoints),intent(in)::this
integer(c_long_long),intent(in)::i
real(c_double),intent(out)::x(3)
logical,intent(out)::ok
x=0;ok=.false.
if(c_associated(this%GetInternalHandle()))ok=c_points_get(this%GetInternalHandle(),i,x)==1
end subroutine
subroutine points_set(this,i,x,ok)
class(vtkPoints),intent(inout)::this
integer(c_long_long),intent(in)::i
real(c_double),intent(in)::x(3)
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle()))ok=c_points_set(this%GetInternalHandle(),i,x)==1
end subroutine
function points_count(this) result(n)
class(vtkPoints),intent(in)::this
integer(c_long_long)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=c_points_count(this%GetInternalHandle())
end function
function points_data_type(this) result(v)
    class(vtkPoints), intent(in) :: this
    integer(ip) :: v

    v = -1_ip
    if (c_associated(this%GetInternalHandle())) v = int(points_data_type_c(this%GetInternalHandle()),ip)
end function
end module
