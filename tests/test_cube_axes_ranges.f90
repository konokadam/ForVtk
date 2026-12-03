program test_cube_axes_ranges
    use vtkCubeAxesActor_m, only: vtkCubeAxesActor
    use vtk_precision_m, only: rp
    implicit none
    type(vtkCubeAxesActor) :: axes
    real(rp) :: r(2), b(6)
    character(:), allocatable :: s
    call axes%New()
    call axes%SetBounds([0.0_rp, 1.0_rp, 0.0_rp, 2.0_rp, 0.0_rp, 3.0_rp])
    call axes%SetXAxisRange([10.0_rp, 100.0_rp])
    call axes%SetXTitle('X coordinate')
    call axes%SetXUnits('m')
    call axes%SetXLabelFormat('%.1f')
    call axes%SetYAxisRange([20.0_rp, 200.0_rp])
    call axes%SetYTitle('Y coordinate')
    call axes%SetYUnits('cm')
    call axes%SetYLabelFormat('%.2f')
    call axes%SetZAxisRange([30.0_rp, 300.0_rp])
    call axes%SetZTitle('Z coordinate')
    call axes%SetZUnits('mm')
    call axes%SetZLabelFormat('%.3f')
    call axes%GetXAxisRange(r)
    if (any(abs(r-[10.0_rp, 100.0_rp]) > 1.e-6_rp)) stop 1
    call axes%GetXTitle(s)
    if (s /= 'X coordinate') stop 4
    call axes%GetXUnits(s)
    if (s /= 'm') stop 4
    call axes%GetXLabelFormat(s)
    if (s /= '%.1f') stop 4
    call axes%GetYAxisRange(r)
    if (any(abs(r-[20.0_rp, 200.0_rp]) > 1.e-6_rp)) stop 2
    call axes%GetYTitle(s)
    if (s /= 'Y coordinate') stop 5
    call axes%GetYUnits(s)
    if (s /= 'cm') stop 5
    call axes%GetYLabelFormat(s)
    if (s /= '%.2f') stop 5
    call axes%GetZAxisRange(r)
    if (any(abs(r-[30.0_rp, 300.0_rp]) > 1.e-6_rp)) stop 3
    call axes%GetZTitle(s)
    if (s /= 'Z coordinate') stop 6
    call axes%GetZUnits(s)
    if (s /= 'mm') stop 6
    call axes%GetZLabelFormat(s)
    if (s /= '%.3f') stop 6
    call axes%GetBounds(b)
    if (any(abs(b-[0.0_rp,1.0_rp,0.0_rp,2.0_rp,0.0_rp,3.0_rp]) > 1.e-6_rp)) stop 7
    call axes%SetXTitle('')
    call axes%GetXTitle(s)
    if (len(s) /= 0) stop 8
    call axes%Delete()
    print *, 'CUBE_AXES_RANGES_PASS'
end program
