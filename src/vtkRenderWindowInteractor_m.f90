module vtkRenderWindowInteractor_m
    use iso_c_binding, only: c_ptr, c_int, c_associated, c_char, c_null_char
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    implicit none
    private
    public :: vtkRenderWindowInteractor

    type, extends(vtkObjectHandle) :: vtkRenderWindowInteractor
    contains
        procedure :: New => create
        procedure :: SetRenderWindow => set_window
        procedure :: ForVtkHasRenderWindow => has_window
        procedure :: Initialize => initialize
        procedure :: Start => start
        procedure :: ForVtkEnablePVDHotkeys => enable_pvd_hotkeys
    end type

    interface
        integer(c_int) function enable_keys(i,m,f0,f1) bind(C,name="ForVtkPVDSeriesViewer_EnablePVDHotkeys")
            import c_ptr, c_int, c_char
            type(c_ptr), value :: i,m
            character(c_char), intent(in) :: f0(*),f1(*)
        end function
        function new_c() bind(c, name='fv_interactor_new') result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine set_window_c(i,w) bind(c, name='fv_interactor_set_window')
            import c_ptr
            type(c_ptr), value :: i,w
        end subroutine
        function has_window_c(i) bind(c, name='fv_interactor_has_window') result(ok)
            import c_ptr,c_int
            type(c_ptr), value :: i
            integer(c_int) :: ok
        end function
        subroutine initialize_c(i) bind(c, name='fv_interactor_initialize')
            import c_ptr
            type(c_ptr), value :: i
        end subroutine
        subroutine start_c(i) bind(c, name='fv_interactor_start')
            import c_ptr
            type(c_ptr), value :: i
        end subroutine
    end interface
contains
    ! ForVtk-specific helper, not a native VTK method. Keep mapper alive during interaction.
    logical function enable_pvd_hotkeys(this, mapper, file0, file1) result(ok)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        type(vtkDataSetMapper), intent(in) :: mapper
        character(*), intent(in) :: file0, file1

        ok = enable_keys(this%GetInternalHandle(), mapper%GetInternalHandle(), &
                         trim(file0)//c_null_char, trim(file1)//c_null_char) == 1
    end function
    subroutine create(this)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine
    subroutine set_window(this, window)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        type(vtkRenderWindow), intent(in) :: window
        if (c_associated(this%GetInternalHandle()) .and. c_associated(window%GetInternalHandle())) &
            call set_window_c(this%GetInternalHandle(), window%GetInternalHandle())
    end subroutine
    logical function has_window(this)
        class(vtkRenderWindowInteractor), intent(in) :: this
        has_window = .false.
        if (c_associated(this%GetInternalHandle())) has_window = has_window_c(this%GetInternalHandle()) /= 0
    end function
    subroutine initialize(this)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call initialize_c(this%GetInternalHandle())
    end subroutine
    subroutine start(this)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call start_c(this%GetInternalHandle())
    end subroutine
end module
