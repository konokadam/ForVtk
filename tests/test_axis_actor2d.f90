program test_axis_actor2d
    use vtkAxisActor2D_m
    use vtkRenderer_m
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkAxisActor2D) :: axis
    type(vtkRenderer) :: renderer
    real(rp) :: v(2)

    call axis%New()
    call axis%SetPoint1([0.25_rp,0.75_rp])
    call axis%GetPoint1(v)
    if (any(abs(v-[0.25_rp,0.75_rp]) > 1.0e-6_rp)) stop 1
    call axis%SetPoint2([0.25_rp,0.75_rp])
    call axis%GetPoint2(v)
    if (any(abs(v-[0.25_rp,0.75_rp]) > 1.0e-6_rp)) stop 2
    call axis%SetRange([0.25_rp,0.75_rp])
    call axis%GetRange(v)
    if (any(abs(v-[0.25_rp,0.75_rp]) > 1.0e-6_rp)) stop 3
    call axis%SetRulerDistance(2.5_rp)
    if (axis%GetRulerDistance() /= 2.5_rp) stop 4
    call axis%SetNumberOfLabels(5_ip)
    if (axis%GetNumberOfLabels() /= 5_ip) stop 5
    call axis%SetNumberOfMinorTicks(5_ip)
    if (axis%GetNumberOfMinorTicks() /= 5_ip) stop 6
    call axis%SetTickLength(5_ip)
    if (axis%GetTickLength() /= 5_ip) stop 7
    call axis%SetMinorTickLength(5_ip)
    if (axis%GetMinorTickLength() /= 5_ip) stop 8
    call axis%SetTickOffset(5_ip)
    if (axis%GetTickOffset() /= 5_ip) stop 9
    call axis%SetPrecision(5_ip)
    if (axis%GetPrecision() /= 5_ip) stop 10
    call axis%SetNotation(2_ip)
    if (axis%GetNotation() /= 2_ip) stop 11
    call axis%RulerModeOn()
    if (.not. axis%GetRulerMode()) stop 12
    call axis%RulerModeOff()
    if (axis%GetRulerMode()) stop 12
    call axis%AdjustLabelsOn()
    if (.not. axis%GetAdjustLabels()) stop 13
    call axis%AdjustLabelsOff()
    if (axis%GetAdjustLabels()) stop 13
    call axis%SnapLabelsToGridOn()
    if (.not. axis%GetSnapLabelsToGrid()) stop 14
    call axis%SnapLabelsToGridOff()
    if (axis%GetSnapLabelsToGrid()) stop 14
    call axis%SkipFirstTickOn()
    if (.not. axis%GetSkipFirstTick()) stop 15
    call axis%SkipFirstTickOff()
    if (axis%GetSkipFirstTick()) stop 15
    call axis%AxisVisibilityOn()
    if (.not. axis%GetAxisVisibility()) stop 16
    call axis%AxisVisibilityOff()
    if (axis%GetAxisVisibility()) stop 16
    call axis%TickVisibilityOn()
    if (.not. axis%GetTickVisibility()) stop 17
    call axis%TickVisibilityOff()
    if (axis%GetTickVisibility()) stop 17
    call axis%LabelVisibilityOn()
    if (.not. axis%GetLabelVisibility()) stop 18
    call axis%LabelVisibilityOff()
    if (axis%GetLabelVisibility()) stop 18
    call axis%TitleVisibilityOn()
    if (.not. axis%GetTitleVisibility()) stop 19
    call axis%TitleVisibilityOff()
    if (axis%GetTitleVisibility()) stop 19
    call renderer%New()
    call renderer%AddActor2D(axis)
    call axis%Delete()
    call renderer%Delete()
    print *, 'AXIS_ACTOR2D_BASIC_PASS'
end program
