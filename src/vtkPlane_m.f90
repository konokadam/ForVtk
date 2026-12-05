module vtkPlane_m
    use iso_c_binding, only: c_ptr, c_associated, c_double
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtk_precision_m, only: rp
    implicit none
    private
    public :: vtkPlane

    type, extends(vtkImplicitFunction) :: vtkPlane
    contains
        procedure :: New => make
        procedure :: SetOrigin => setorigin_f
        procedure :: GetOrigin => getorigin_f
        procedure :: SetNormal => setnormal_f
        procedure :: GetNormal => getnormal_f
    end type

    interface
        function new_c() bind(c, name="vtkPlane_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function

        subroutine setorigin_c(p,v) bind(c, name="vtkPlane_SetOrigin")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine

        subroutine getorigin_c(p,v) bind(c, name="vtkPlane_GetOrigin")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine

        subroutine setnormal_c(p,v) bind(c, name="vtkPlane_SetNormal")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine

        subroutine getnormal_c(p,v) bind(c, name="vtkPlane_GetNormal")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
    end interface
contains
    subroutine make(this)
        class(vtkPlane), intent(inout) :: this

        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine setorigin_f(this, v)
        class(vtkPlane), intent(inout) :: this
        real(rp), intent(in) :: v(3)

        if (c_associated(this%GetInternalHandle())) &
            call setorigin_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    subroutine getorigin_f(this, v)
        class(vtkPlane), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call getorigin_c(this%GetInternalHandle(), tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine setnormal_f(this, v)
        class(vtkPlane), intent(inout) :: this
        real(rp), intent(in) :: v(3)

        if (c_associated(this%GetInternalHandle())) &
            call setnormal_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    subroutine getnormal_f(this, v)
        class(vtkPlane), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call getnormal_c(this%GetInternalHandle(), tmp)
        v = real(tmp,rp)
    end subroutine
end module
