module vtkRenderWindowInteractor_m
    use iso_c_binding, only: c_ptr, c_int, c_associated, c_char, c_null_char, c_funptr, c_funloc, c_null_ptr, c_int64_t
    use vtk_precision_m, only: id
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    implicit none
    private
    public :: vtkRenderWindowInteractor

    abstract interface
        subroutine key_callback(key, context) bind(C)
            import c_int, c_ptr
            integer(c_int), value :: key
            type(c_ptr), value :: context
        end subroutine
        integer(c_int) function char_callback(key, context) bind(C)
            import c_int, c_ptr
            integer(c_int), value :: key
            type(c_ptr), value :: context
        end function
    end interface

    type, extends(vtkObjectHandle) :: vtkRenderWindowInteractor
    contains
        procedure :: New => create
        procedure :: SetRenderWindow => set_window
        procedure :: ForVtkHasRenderWindow => has_window
        procedure :: Initialize => initialize
        procedure :: Start => start
        procedure :: ForVtkAddKeyPressObserver => add_key_observer
        procedure :: ForVtkAddCharObserver => add_char_observer
        procedure :: ForVtkInvokeCharEvent => invoke_char_event
        procedure :: RemoveObserver => remove_observer
        procedure :: KeyPressEvent => key_press_event
        procedure :: ForVtkInvokeKeyPressEvent => invoke_key_event
        procedure :: SetKeyCode => set_key_code
        procedure :: ForVtkEnablePVDHotkeys => enable_pvd_hotkeys
    end type

    interface
        function add_char_c(i, callback, context) bind(C, name='fv_interactor_add_char_observer') result(tag)
            import c_ptr, c_funptr, c_int64_t
            type(c_ptr), value :: i, context
            type(c_funptr), value :: callback
            integer(c_int64_t) :: tag
        end function
        integer(c_int) function invoke_char_c(i) bind(C, name='fv_interactor_invoke_char_event')
            import c_ptr, c_int
            type(c_ptr), value :: i
        end function
        function add_key_c(i, callback, context) bind(C, name='fv_interactor_add_key_observer') result(tag)
            import c_ptr, c_funptr, c_int64_t
            type(c_ptr), value :: i, context
            type(c_funptr), value :: callback
            integer(c_int64_t) :: tag
        end function
        subroutine remove_c(i, tag) bind(C, name='fv_interactor_remove_observer')
            import c_ptr, c_int64_t
            type(c_ptr), value :: i
            integer(c_int64_t), value :: tag
        end subroutine
        subroutine press_c(i) bind(C, name='fv_interactor_key_press_event')
            import c_ptr
            type(c_ptr), value :: i
        end subroutine
        subroutine invoke_key_c(i) bind(C, name="fv_interactor_invoke_key_event")
            import c_ptr
            type(c_ptr), value :: i
        end subroutine
        subroutine code_c(i, key) bind(C, name='fv_interactor_set_key_code')
            import c_ptr, c_int
            type(c_ptr), value :: i
            integer(c_int), value :: key
        end subroutine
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
    function add_key_observer(this, callback, context) result(tag)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        procedure(key_callback) :: callback
        type(c_ptr), optional, intent(in) :: context
        integer(id) :: tag
        type(c_ptr) :: data

        data = c_null_ptr
        if (present(context)) data = context
        tag = int(add_key_c(this%GetInternalHandle(), c_funloc(callback), data), id)
    end function

    function add_char_observer(this, callback, context) result(tag)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        procedure(char_callback) :: callback
        type(c_ptr), optional, intent(in) :: context
        integer(id) :: tag
        type(c_ptr) :: data

        data = c_null_ptr
        if (present(context)) data = context
        tag = int(add_char_c(this%GetInternalHandle(), c_funloc(callback), data), id)
    end function

    logical function invoke_char_event(this) result(consumed)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        consumed = invoke_char_c(this%GetInternalHandle()) /= 0
    end function

    subroutine remove_observer(this, tag)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        integer(id), intent(in) :: tag
        call remove_c(this%GetInternalHandle(), int(tag, c_int64_t))
    end subroutine

    subroutine key_press_event(this)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        call press_c(this%GetInternalHandle())
    end subroutine

    subroutine invoke_key_event(this)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        call invoke_key_c(this%GetInternalHandle())
    end subroutine

    subroutine set_key_code(this, key)
        class(vtkRenderWindowInteractor), intent(inout) :: this
        character(kind=c_char), intent(in) :: key
        call code_c(this%GetInternalHandle(), iachar(key, kind=c_int))
    end subroutine
end module
