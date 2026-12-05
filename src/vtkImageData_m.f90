module vtkImageData_m
use vtk_precision_m, only: rp, ip
use vtk_structured_common_m
use ForVtkObjectHandleABI_m, only: c_struct_new
use iso_c_binding,only:c_int,c_ptr,c_double,c_associated
implicit none
private
public :: vtkImageData
type,extends(vtkStructuredBase)::vtkImageData
contains
procedure :: New => new_obj
procedure :: GetOrigin => get_origin
procedure :: GetSpacing => get_spacing
procedure :: GetExtent => get_extent
procedure :: SetExtent => set_extent
end type
interface
    subroutine get_origin_c(p, x) bind(C, name="vtkImageData_GetOrigin")
        import :: c_ptr, c_int, c_double
        type(c_ptr), value :: p
        real(c_double), intent(out) :: x(3)
    end subroutine
    subroutine get_spacing_c(p, x) bind(C, name="vtkImageData_GetSpacing")
        import :: c_ptr, c_int, c_double
        type(c_ptr), value :: p
        real(c_double), intent(out) :: x(3)
    end subroutine
    subroutine get_extent_c(p, x) bind(C, name="vtkImageData_GetExtent")
        import :: c_ptr, c_int, c_double
        type(c_ptr), value :: p
        integer(c_int), intent(out) :: x(6)
    end subroutine
    subroutine set_extent_c(p, x) bind(C, name="vtkImageData_SetExtent")
        import :: c_ptr, c_int, c_double
        type(c_ptr), value :: p
        integer(c_int), intent(in) :: x(6)
    end subroutine
end interface
contains
    subroutine get_origin(this, x)
        class(vtkImageData), intent(in) :: this
        real(rp), intent(out) :: x(3)
        real(c_double) :: native_x(3)

        if (.not. c_associated(this%GetInternalHandle())) error stop "Invalid ImageData"
        call get_origin_c(this%GetInternalHandle(), native_x)
        x = real(native_x, rp)
    end subroutine

    subroutine get_spacing(this, x)
        class(vtkImageData), intent(in) :: this
        real(rp), intent(out) :: x(3)
        real(c_double) :: native_x(3)

        if (.not. c_associated(this%GetInternalHandle())) error stop "Invalid ImageData"
        call get_spacing_c(this%GetInternalHandle(), native_x)
        x = real(native_x, rp)
    end subroutine

    subroutine get_extent(this, x)
        class(vtkImageData), intent(in) :: this
        integer(ip), intent(out) :: x(6)
        integer(c_int) :: native_x(6)
        if (.not. c_associated(this%GetInternalHandle())) error stop "Invalid ImageData"
        call get_extent_c(this%GetInternalHandle(), native_x)
        x = int(native_x, ip)
    end subroutine

    subroutine set_extent(this, x)
        class(vtkImageData), intent(inout) :: this
        integer(ip), intent(in) :: x(6)
        if (.not. c_associated(this%GetInternalHandle())) error stop "Invalid ImageData"
        call set_extent_c(this%GetInternalHandle(), int(x, c_int))
    end subroutine


subroutine new_obj(this)
class(vtkImageData),intent(inout)::this
this%kind=1_c_int
call this%AdoptInternalHandle(c_struct_new(this%kind))
end subroutine
end module
