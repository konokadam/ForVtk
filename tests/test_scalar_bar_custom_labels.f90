program test_scalar_bar_custom_labels
    use iso_c_binding, only: c_associated
    use vtk_precision_m, only: rp, ip, id
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    implicit none

    real(rp), parameter :: ticks(*) = [0.0_rp, 0.125_rp, 0.25_rp, 0.625_rp, 0.875_rp, 1.0_rp]
    type(vtkScalarBarActor) :: bar
    type(vtkDoubleArray) :: labels, retained, output, empty
    integer(id) :: i
    logical :: ok

    call bar%New()
    call output%New()
    call check_auto()
    call bar%SetMaximumNumberOfColors(5_ip)
    if (bar%GetMaximumNumberOfColors() /= 5_ip) error stop 'color limit'

    call labels%New()
    call labels%SetNumberOfTuples(size(ticks, kind=id), ok)
    if (.not. ok) error stop 'resize'
    do i = 1_id, size(ticks, kind=id)
        call labels%SetValue(i-1_id, ticks(i), ok)
        if (.not. ok) error stop 'set tick'
    end do
    call bar%SetCustomLabels(labels)
    call labels%Delete()
    call bar%UseCustomLabelsOn()
    if (.not. bar%GetUseCustomLabels()) error stop 'on'
    call bar%GetCustomLabels(retained)
    call verify(retained)
    call bar%GetCustomLabels(retained)
    call verify(retained)

    call bar%UseCustomLabelsOff()
    if (bar%GetUseCustomLabels()) error stop 'off'
    call bar%GetCustomLabels(output)
    call verify(output)
    call output%Delete()

    call bar%SetUseCustomLabels(.true.)
    if (.not. bar%GetUseCustomLabels()) error stop 'enable'
    call bar%SetCustomLabels()
    call check_auto()
    call verify(retained)

    call bar%SetCustomLabels(retained)
    call bar%SetUseCustomLabels(.false.)
    if (bar%GetUseCustomLabels()) error stop 'disable'
    call bar%UseCustomLabelsOn()
    call bar%GetCustomLabels(output)
    if (.not. c_associated(output%GetInternalHandle(), retained%GetInternalHandle())) error stop 'identity'
    call bar%SetCustomLabels(empty)
    call check_auto()
    if (bar%GetMaximumNumberOfColors() /= 5_ip) error stop 'reset changed colors'

    call bar%SetCustomLabels(retained)
    call retained%Delete()
    call bar%GetCustomLabels(output)
    call bar%Delete()
    call verify(output)
    call output%Delete()
    print '(a)', 'BAR_LABELS01_PASS ticks=6 colors=5 null_reset=2 retained=1'

contains
    subroutine check_auto()
        if (bar%GetUseCustomLabels()) error stop 'custom mode still active'
        call bar%GetCustomLabels(output)
        if (c_associated(output%GetInternalHandle())) error stop 'expected null'
    end subroutine

    subroutine verify(array)
        type(vtkDoubleArray), intent(in) :: array
        real(rp) :: value
        integer(id) :: j
        logical :: success

        if (array%GetNumberOfTuples() /= size(ticks, kind=id)) error stop 'tick count'
        do j = 1_id, size(ticks, kind=id)
            call array%GetValue(j-1_id, value, success)
            if (.not. success) error stop 'read tick'
            if (value /= ticks(j)) error stop 'tick mismatch'
        end do
    end subroutine
end program
