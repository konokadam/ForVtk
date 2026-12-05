program test_camera_projection
    use vtkCamera_m, only: vtkCamera
    use vtk_precision_m, only: rp
    implicit none

    type(vtkCamera) :: camera
    real(rp) :: direction(3), up(3), focal(3), position(3)
    real(rp), parameter :: tol = 1.e-6_rp

    call camera%New()
    call camera%SetPosition(10._rp, 0._rp, 0._rp)
    call camera%SetFocalPoint(0._rp, 0._rp, 0._rp)
    call camera%GetDirectionOfProjection(direction)
    if (.not. all(abs(direction - [-1._rp, 0._rp, 0._rp]) < tol)) error stop 'direction'
    if (.not. (abs(camera%GetDistance() - 10._rp) < tol)) error stop 'distance'

    call camera%SetDistance(4._rp)
    call camera%GetPosition(position)
    call camera%GetFocalPoint(focal)
    if (.not. all(abs(position - [10._rp, 0._rp, 0._rp]) < tol)) error stop 'position'
    if (.not. all(abs(focal - [6._rp, 0._rp, 0._rp]) < tol)) error stop 'focal point'
    if (.not. (abs(camera%GetDistance() - 4._rp) < tol)) error stop 'new distance'

    call camera%SetViewUp(1._rp, 0._rp, 1._rp)
    call camera%OrthogonalizeViewUp()
    call camera%GetViewUp(up)
    call camera%GetDirectionOfProjection(direction)
    if (.not. (abs(dot_product(up, direction)) < tol)) error stop 'orthogonality'
    if (.not. (abs(norm2(up) - 1._rp) < tol)) error stop 'unit view up'

    call camera%SetParallelProjection(.true.)
    if (.not. camera%GetParallelProjection()) error stop 'parallel setter'
    call camera%SetParallelProjection(.false.)
    if (camera%GetParallelProjection()) error stop 'perspective setter'
    call camera%ParallelProjectionOn()
    if (.not. camera%GetParallelProjection()) error stop 'parallel on'
    call camera%ParallelProjectionOff()
    if (camera%GetParallelProjection()) error stop 'parallel off'

    call camera%Delete()
    print *, 'VIEW03_CAMERA_PROJECTION_PASS'
end program test_camera_projection
