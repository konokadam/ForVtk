module vtkBox_m
    use iso_c_binding, only: c_ptr, c_associated, c_double
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtk_precision_m, only: rp
    implicit none
    private
    public :: vtkBox

    type, extends(vtkImplicitFunction) :: vtkBox
    contains
        procedure :: New => make
        procedure :: SetBounds => setbounds_f
        procedure :: GetBounds => getbounds_f
    end type

    interface
        function new_c() bind(c, name="vtkBox_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function

        subroutine setbounds_c(p,v) bind(c, name="vtkBox_SetBounds")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(6)
        end subroutine

        subroutine getbounds_c(p,v) bind(c, name="vtkBox_GetBounds")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(6)
        end subroutine
    end interface
contains
    subroutine make(this)
        class(vtkBox), intent(inout) :: this

        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine setbounds_f(this, v)
        class(vtkBox), intent(inout) :: this
        real(rp), intent(in) :: v(6)

        if (c_associated(this%GetInternalHandle())) &
            call setbounds_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    subroutine getbounds_f(this, v)
        class(vtkBox), intent(in) :: this
        real(rp), intent(out) :: v(6)
        real(c_double) :: tmp(6)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call getbounds_c(this%GetInternalHandle(), tmp)
        v = real(tmp,rp)
    end subroutine
end module
