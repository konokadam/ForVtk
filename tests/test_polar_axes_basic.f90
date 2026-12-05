program test_polar_axes_basic
    use iso_c_binding, only: c_associated
    use vtk_precision_m, only: rp
    use vtkRenderer_m, only: vtkRenderer
    use vtkCamera_m, only: vtkCamera
    use vtkPolarAxesActor_m, only: vtkPolarAxesActor
    implicit none
    type(vtkRenderer) :: renderer
    type(vtkCamera) :: camera, retained
    type(vtkPolarAxesActor) :: polar

    call renderer%New()
    call renderer%GetActiveCamera(camera)
    if (.not. c_associated(camera%GetInternalHandle())) stop 1
    call polar%New()
    if (.not. c_associated(polar%GetInternalHandle())) stop 2
    call polar%SetCamera(camera)
    call polar%GetCamera(retained)
    if (.not. c_associated(camera%GetInternalHandle(), retained%GetInternalHandle())) stop 3
    call renderer%AddActor(polar)
    if (renderer%ForVtkGetActorCount() /= 1) stop 4

    call camera%Delete()
    call renderer%Delete()
    call polar%GetCamera(camera)
    if (.not. c_associated(camera%GetInternalHandle(), retained%GetInternalHandle())) stop 5
    call polar%Delete()
    call camera%Azimuth(10.0_rp)
    call camera%Delete()
    call retained%Delete()
    print *, 'POLAR_AXES_BASIC_PASS'
end program
