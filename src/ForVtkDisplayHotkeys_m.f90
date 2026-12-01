module ForVtkDisplayHotkeys_m
    use iso_c_binding, only: c_ptr, c_int
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    use vtkActor_m, only: vtkActor
    implicit none
    private
    public :: ForVtkEnableDisplayModeHotkeys
    interface
        function enable_c(i, a) bind(c, name='fv_enable_display_hotkeys') result(ok)
            import c_ptr, c_int
            type(c_ptr), value :: i, a
            integer(c_int) :: ok
        end function
    end interface
contains
    logical function ForVtkEnableDisplayModeHotkeys(interactor, actor) result(ok)
        type(vtkRenderWindowInteractor), intent(in) :: interactor
        type(vtkActor), intent(in) :: actor
        ok = enable_c(interactor%GetInternalHandle(), actor%GetInternalHandle()) /= 0
    end function
end module
