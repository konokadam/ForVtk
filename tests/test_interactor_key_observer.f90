module key_observer_test_m
    use iso_c_binding, only: c_char, c_ptr, c_int, c_f_pointer
    implicit none
contains
    subroutine receive_key(key, context) bind(C)
        integer(c_int), value :: key
        type(c_ptr), value :: context
        integer(c_int), pointer, volatile :: count

        call c_f_pointer(context, count)
        print *, 'REL02B_KEY_CALLBACK_CODE=', key, ' COUNT_BEFORE=', count
        if (key == iachar('1', kind=c_int)) count = count + 1_c_int
        print *, 'REL02B_KEY_COUNT_AFTER=', count
    end subroutine
    integer(c_int) function receive_char(key, context) bind(C) result(consumed)
        integer(c_int), value :: key
        type(c_ptr), value :: context
        integer(c_int), pointer, volatile :: count

        call c_f_pointer(context, count)
        print *, 'REL02B_CHAR_CALLBACK_CODE=', key, ' COUNT_BEFORE=', count
        count = count + 1_c_int
        consumed = 0_c_int
        if (key == iachar('~', kind=c_int)) consumed = 1_c_int
    end function
end module

program test_interactor_key_observer
    use iso_c_binding, only: c_int, c_loc, c_char
    use vtk_precision_m, only: id
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderer_m, only: vtkRenderer
    use key_observer_test_m, only: receive_key, receive_char
    implicit none

    type(vtkRenderWindowInteractor) :: interactor
    type(vtkRenderWindow) :: window
    type(vtkRenderer) :: renderer
    integer(c_int), target, volatile :: char_count = 0
    integer(c_int), target, volatile :: count = 0
    integer(id) :: tag
    logical :: consumed

    ! Provide the native style with a valid window, without rendering.
    call window%New()
    call renderer%New()
    call window%AddRenderer(renderer)
    call interactor%New()
    call interactor%SetRenderWindow(window)
    tag = interactor%ForVtkAddKeyPressObserver(receive_key, c_loc(count))
    if (tag <= 0_id) error stop 'observer registration'
    call interactor%SetKeyCode(c_char_'1')
    call interactor%ForVtkInvokeKeyPressEvent()
    print *, 'REL02B_KEY_COUNT_OBSERVED=', count
    if (count /= 1) error stop 'callback delivery'
    call interactor%SetKeyCode(c_char_'2')
    call interactor%ForVtkInvokeKeyPressEvent()
    if (count /= 1) error stop 'key filtering'
    call interactor%RemoveObserver(tag)
    call interactor%SetKeyCode(c_char_'1')
    call interactor%ForVtkInvokeKeyPressEvent()
    if (count /= 1) error stop 'observer removal'
    tag = interactor%ForVtkAddCharObserver(receive_char, c_loc(char_count))
    if (tag <= 0_id) error stop 'char observer registration'
    call interactor%SetKeyCode(c_char_'~')
    consumed = interactor%ForVtkInvokeCharEvent()
    if (.not. consumed) error stop 'char not consumed'
    call interactor%SetKeyCode(c_char_'!')
    consumed = interactor%ForVtkInvokeCharEvent()
    if (consumed) error stop 'unexpected consumption'
    if (char_count /= 2_c_int) error stop 'char callback delivery'
    call interactor%RemoveObserver(tag)
    call interactor%SetKeyCode(c_char_'~')
    consumed = interactor%ForVtkInvokeCharEvent()
    if (consumed) error stop 'char observer removal'
    if (char_count /= 2_c_int) error stop 'char callback after removal'
    print *, 'VIEW06C_CHAR_OBSERVER_PASS'
    call interactor%Delete()
    call window%Delete()
    call renderer%Delete()
    print *, 'VIEW06A_KEY_OBSERVER_PASS'
end program
