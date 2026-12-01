module ForVtkLifecycleDiagnostics_m
    use iso_c_binding, only: c_ptr, c_int
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    implicit none
    private
    public :: ForVtkPrintLifecycleDiagnostics
    interface
        subroutine diag_c(w, i, stage) bind(c, name='fv_rc3b6_lifecycle_diag')
            import c_ptr, c_int
            type(c_ptr), value :: w, i
            integer(c_int), value :: stage
        end subroutine
    end interface
contains
    subroutine ForVtkPrintLifecycleDiagnostics(window, interactor, stage)
        type(vtkRenderWindow), intent(in) :: window
        type(vtkRenderWindowInteractor), intent(in) :: interactor
        integer, intent(in) :: stage
        call diag_c(window%GetInternalHandle(), interactor%GetInternalHandle(), int(stage,c_int))
    end subroutine
end module
