program test_cube_axes_axis_labels
    use iso_c_binding, only: c_associated
    use vtk_precision_m, only: ip, id
    use vtkCubeAxesActor_m, only: vtkCubeAxesActor
    use vtkStringArray_m, only: vtkStringArray
    implicit none

    type(vtkCubeAxesActor) :: axes
    type(vtkStringArray) :: labels, labels_out, check, null_labels
    character(6), parameter :: ticks(5) = ['start ', 'low   ', 'center', 'high  ', 'end   ']
    integer :: i

    call axes%New()
    call labels%New()
    if (labels%InsertNextValue('Y reference') /= 0_id) error stop 'Y setup'
    call axes%SetAxisLabels(1_ip, labels)
    call labels%Delete()

    call labels%New()
    do i = 1, size(ticks)
        if (labels%InsertNextValue(trim(ticks(i))) /= int(i-1,id)) error stop 'X setup'
    end do
    call axes%SetAxisLabels(0_ip, labels)
    call labels%Delete()
    call axes%GetAxisLabels(0_ip, labels_out)
    call verify_x()

    call axes%SetAxisLabels(0_ip)
    call axes%GetAxisLabels(1_ip, check)
    if (check%GetValue(0_id) /= 'Y reference') error stop 'Y changed'
    call axes%GetAxisLabels(0_ip, check)
    if (c_associated(check%GetInternalHandle())) error stop 'X reset failed'

    call axes%SetAxisLabels(2_ip, labels_out)
    call axes%SetAxisLabels(2_ip, null_labels)
    call axes%GetAxisLabels(2_ip, check)
    if (c_associated(check%GetInternalHandle())) error stop 'Z reset failed'
    call axes%Delete()
    call verify_x()
    call labels_out%Delete()
    print '(a)', 'CUBE_AXES_LABELS_PASS x=5 y_preserved=1 automatic=1 retained=1'

contains
    subroutine verify_x()
        integer :: j
        if (labels_out%GetNumberOfValues() /= 5_id) error stop 'X count'
        do j = 1, size(ticks)
            if (labels_out%GetValue(int(j-1,id)) /= ticks(j)) error stop 'X value'
        end do
    end subroutine
end program
