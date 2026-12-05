program test_camera_directions
    use vtkCamera_m, only: vtkCamera
    use vtk_precision_m, only: rp
    implicit none

    type(vtkCamera) :: camera
    real(rp), parameter :: center(3) = [6._rp, 3._rp, 2._rp]
    real(rp), parameter :: radius = 30._rp, scale = 11._rp
    real(rp), parameter :: tol = 1.e-6_rp
    real(rp), parameter :: zup(3) = [0._rp, 0._rp, 1._rp]
    real(rp), parameter :: yup(3) = [0._rp, 1._rp, 0._rp]

    call camera%New()
    call camera%SetFocalPoint(center)
    call camera%ParallelProjectionOn()
    call camera%SetParallelScale(scale)

    call check_direction('+X', [1._rp, 0._rp, 0._rp], zup)
    call check_direction('-X', [-1._rp, 0._rp, 0._rp], zup)
    call check_direction('+Y', [0._rp, 1._rp, 0._rp], zup)
    call check_direction('-Y', [0._rp, -1._rp, 0._rp], zup)
    call check_direction('+Z', [0._rp, 0._rp, 1._rp], yup)
    call check_direction('-Z', [0._rp, 0._rp, -1._rp], yup)
    call check_direction('isometric', [1._rp, 1._rp, 1._rp], zup)
    call check_direction('custom', [2._rp, -3._rp, 4._rp], zup)

    call camera%Delete()
    print *, 'VIEW04_CAMERA_DIRECTIONS_PASS'

contains

    subroutine check_direction(label, offset, up_hint)
        character(*), intent(in) :: label
        real(rp), intent(in) :: offset(3), up_hint(3)
        real(rp) :: unit(3), expected_up(3), expected_position(3)
        real(rp) :: position(3), focal(3), direction(3), up(3)

        unit = offset / norm2(offset)
        expected_position = center + radius * unit
        expected_up = up_hint - dot_product(up_hint, unit) * unit
        expected_up = expected_up / norm2(expected_up)

        call camera%SetPosition(expected_position)
        call camera%SetViewUp(up_hint)
        call camera%OrthogonalizeViewUp()
        call camera%GetPosition(position)
        call camera%GetFocalPoint(focal)
        call camera%GetDirectionOfProjection(direction)
        call camera%GetViewUp(up)

        print *, 'Checking ', label
        if (.not. all(abs(position - expected_position) < tol)) error stop 'position'
        if (.not. all(abs(focal - center) < tol)) error stop 'focal point'
        if (.not. all(abs(direction + unit) < tol)) error stop 'direction'
        if (.not. all(abs(up - expected_up) < tol)) error stop 'view up'
        if (.not. (abs(norm2(direction) - 1._rp) < tol)) error stop 'unit direction'
        if (.not. (abs(norm2(up) - 1._rp) < tol)) error stop 'unit up'
        if (.not. (abs(dot_product(direction, up)) < tol)) error stop 'orthogonality'
        if (.not. (abs(camera%GetDistance() - radius) < tol)) error stop 'distance'
        if (.not. camera%GetParallelProjection()) error stop 'projection'
        if (.not. (abs(camera%GetParallelScale() - scale) < tol)) error stop 'scale'
        print *, 'VIEW04_DIRECTION_PASS ', label
    end subroutine check_direction

end program test_camera_directions
