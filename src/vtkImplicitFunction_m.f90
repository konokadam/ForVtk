module vtkImplicitFunction_m
    use iso_c_binding, only: c_ptr, c_associated, c_double
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtk_precision_m, only: rp
    implicit none
    private
    public :: vtkImplicitFunction

    type, abstract, extends(vtkObjectHandle) :: vtkImplicitFunction
    contains
        procedure :: FunctionValue => functionvalue_f
        procedure :: FunctionGradient => functiongradient_f
    end type

    interface
        function functionvalue_c(p,x) bind(c, name="vtkImplicitFunction_FunctionValue") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: x(3)
            real(c_double) :: v
        end function

        subroutine functiongradient_c(p,x,g) bind(c, name="vtkImplicitFunction_FunctionGradient")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: x(3)
            real(c_double), intent(out) :: g(3)
        end subroutine
    end interface
contains
    function functionvalue_f(this, x) result(v)
        class(vtkImplicitFunction), intent(in) :: this
        real(rp), intent(in) :: x(3)
        real(rp) :: v

        v = 0.0_rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(functionvalue_c(this%GetInternalHandle(), real(x,c_double)),rp)
    end function

    subroutine functiongradient_f(this, x, g)
        class(vtkImplicitFunction), intent(in) :: this
        real(rp), intent(in) :: x(3)
        real(rp), intent(out) :: g(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call functiongradient_c(this%GetInternalHandle(), real(x,c_double), tmp)
        g = real(tmp,rp)
    end subroutine
end module
