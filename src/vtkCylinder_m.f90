module vtkCylinder_m
    use iso_c_binding, only: c_ptr, c_associated, c_double
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtk_precision_m, only: rp
    implicit none
    private
    public :: vtkCylinder

    type, extends(vtkImplicitFunction) :: vtkCylinder
    contains
        procedure :: New => make
        procedure :: SetCenter => setcenter_f
        procedure :: GetCenter => getcenter_f
        procedure :: SetAxis => setaxis_f
        procedure :: GetAxis => getaxis_f
        procedure :: SetRadius => setradius_f
        procedure :: GetRadius => getradius_f
    end type

    interface
        function new_c() bind(c, name="vtkCylinder_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function

        subroutine setcenter_c(p,v) bind(c, name="vtkCylinder_SetCenter")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine

        subroutine getcenter_c(p,v) bind(c, name="vtkCylinder_GetCenter")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine

        subroutine setaxis_c(p,v) bind(c, name="vtkCylinder_SetAxis")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine

        subroutine getaxis_c(p,v) bind(c, name="vtkCylinder_GetAxis")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine

        subroutine setradius_c(p,v) bind(c, name="vtkCylinder_SetRadius")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in), value :: v
        end subroutine

        subroutine getradius_c(p,v) bind(c, name="vtkCylinder_GetRadius")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
    end interface
contains
    subroutine make(this)
        class(vtkCylinder), intent(inout) :: this

        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine setcenter_f(this, v)
        class(vtkCylinder), intent(inout) :: this
        real(rp), intent(in) :: v(3)

        if (c_associated(this%GetInternalHandle())) &
            call setcenter_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    subroutine getcenter_f(this, v)
        class(vtkCylinder), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call getcenter_c(this%GetInternalHandle(), tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine setaxis_f(this, v)
        class(vtkCylinder), intent(inout) :: this
        real(rp), intent(in) :: v(3)

        if (c_associated(this%GetInternalHandle())) &
            call setaxis_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    subroutine getaxis_f(this, v)
        class(vtkCylinder), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call getaxis_c(this%GetInternalHandle(), tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine setradius_f(this, v)
        class(vtkCylinder), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call setradius_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    subroutine getradius_f(this, v)
        class(vtkCylinder), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call getradius_c(this%GetInternalHandle(), tmp)
        v = real(tmp,rp)
    end subroutine
end module
