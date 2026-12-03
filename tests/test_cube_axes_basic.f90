program test_cube_axes_basic
    use iso_c_binding, only: c_associated
    use vtk_precision_m, only: rp
    use vtkRenderer_m, only: vtkRenderer
    use vtkCamera_m, only: vtkCamera
    use vtkCubeAxesActor_m, only: vtkCubeAxesActor
    implicit none
    type(vtkRenderer) :: renderer
    type(vtkCamera) :: camera, retained
    type(vtkCubeAxesActor) :: axes
    real(rp) :: bounds(6), actual(6)

    bounds = [-1.0_rp, 2.0_rp, -3.0_rp, 4.0_rp, -5.0_rp, 6.0_rp]
    call renderer%New()
    call renderer%GetActiveCamera(camera)
    if (.not. c_associated(camera%GetInternalHandle())) stop 1
    call axes%New()
    call axes%SetCamera(camera)
    call axes%SetBounds(bounds)
    call axes%GetBounds(actual)
    if (any(abs(actual-bounds) > 1.e-6_rp)) stop 2
    call axes%GetCamera(retained)
    if (.not. c_associated(camera%GetInternalHandle(),retained%GetInternalHandle())) stop 3
    call renderer%AddActor(axes)
    if (renderer%ForVtkGetActorCount() /= 1) stop 4
    call camera%Delete()
    call renderer%Delete()
    call axes%GetCamera(camera)
    if (.not. c_associated(camera%GetInternalHandle(),retained%GetInternalHandle())) stop 5
    call axes%Delete()
    call camera%Delete()
    call retained%Delete()
    print *, 'CUBE_AXES_BASIC_PASS'
end program
