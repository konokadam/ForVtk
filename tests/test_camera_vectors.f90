program test_camera_vectors
    use vtkCamera_m, only: vtkCamera
    use vtk_precision_m, only: rp
    implicit none

    type(vtkCamera) :: camera
    real(rp) :: v(3), saved(3)

    call camera%New()
    call camera%SetFocalPoint([6._rp, 3._rp, 2._rp])
    call camera%SetPosition(36._rp, 3._rp, 2._rp)
    call camera%SetViewUp([0._rp, 0._rp, 1._rp])
    call camera%GetFocalPoint(v)
    call check(v, [6._rp, 3._rp, 2._rp])
    call camera%GetPosition(saved)
    call check(saved, [36._rp, 3._rp, 2._rp])
    call camera%GetViewUp(v)
    call check(v, [0._rp, 0._rp, 1._rp])

    call camera%SetFocalPoint(1._rp, 2._rp, 3._rp)
    call camera%SetPosition([1._rp, 12._rp, 3._rp])
    call camera%SetViewUp(0._rp, 0._rp, 2._rp)
    call camera%GetFocalPoint(v)
    call check(v, [1._rp, 2._rp, 3._rp])
    call camera%GetPosition(v)
    call check(v, [1._rp, 12._rp, 3._rp])
    call camera%GetViewUp(v)
    call check(v, [0._rp, 0._rp, 1._rp])
    call camera%Delete()
    call check(saved, [36._rp, 3._rp, 2._rp])
    print *, 'VIEW02_CAMERA_VECTORS_PASS'
contains
    subroutine check(actual, expected)
        real(rp), intent(in) :: actual(3), expected(3)
        if (.not. all(abs(actual - expected) <= 1.e-6_rp)) &
            error stop 'camera vector mismatch'
    end subroutine
end program test_camera_vectors
