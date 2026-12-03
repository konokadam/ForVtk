program test_axis_visual_options
    use vtk_precision_m, only: rp, id
    use vtkCamera_m, only: vtkCamera
    use vtkAxisActor_m, only: vtkAxisActor
    use vtkCubeAxesActor_m, only: vtkCubeAxesActor
    use vtkProperty_m, only: vtkProperty
    use vtkStringArray_m, only: vtkStringArray
    implicit none

    type(vtkCamera) :: camera
    type(vtkAxisActor) :: axis
    type(vtkCubeAxesActor) :: cube
    type(vtkProperty) :: prop
    type(vtkStringArray) :: labels
    integer(id) :: k
    logical :: visible
    real(rp), parameter :: tol = 1.e-6_rp

    call camera%New()
    call camera%Azimuth(25._rp)
    call camera%Elevation(20._rp)
    call camera%Zoom(1.25_rp)

    call cube%New()
    call cube%SetCamera(camera)
    call cube%SetScreenSize(8._rp)
    call cube%SetLabelOffset(12._rp)
    if (abs(cube%GetLabelOffset()-12._rp)>tol) error stop 'LabelOffset'

    call axis%New()
    call axis%SetCamera(camera)
    call axis%SetTitleScale(0.12_rp)
    call axis%SetLabelScale(0.10_rp)
    call labels%New()
    k = labels%InsertNextValue('0')
    k = labels%InsertNextValue('1')
    call axis%SetLabels(labels)
    call axis%LabelVisibilityOn()
    call axis%GetLabelVisibility(visible)
    if (.not. visible) error stop 'LabelVisibility'

    call prop%New()
    call prop%SetAmbient(0.35_rp)
    call prop%SetDiffuse(0.65_rp)
    if (abs(prop%GetAmbient()-0.35_rp)>tol) error stop 'Ambient'
    if (abs(prop%GetDiffuse()-0.65_rp)>tol) error stop 'Diffuse'

    call prop%Delete()
    call axis%Delete()
    call labels%Delete()
    call cube%Delete()
    call camera%Delete()
    print *, 'AXIS_VISUAL_OPTIONS_PASS'
end program
