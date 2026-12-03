program test_axis_actor2d_style
    use vtkAxisActor2D_m
    use vtkTextProperty_m
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkAxisActor2D) :: axis
    type(vtkTextProperty) :: prop, retained
    character(:), allocatable :: s
    real(rp) :: r(2)

    call axis%New()
    call axis%SetTitle('Distance (m)')
    call axis%GetTitle(s)
    if (s /= 'Distance (m)') stop 1
    call axis%SetLabelFormat('{:.2f}')
    call axis%GetLabelFormat(s)
    if (s /= '{:.2f}') stop 2
    call axis%SetTitlePosition(0.25_rp)
    if (abs(axis%GetTitlePosition()-0.25_rp)>1.e-6_rp) stop 3
    call axis%SetFontFactor(1.5_rp)
    if (abs(axis%GetFontFactor()-1.5_rp)>1.e-6_rp) stop 4
    call axis%SetLabelFactor(0.5_rp)
    if (abs(axis%GetLabelFactor()-0.5_rp)>1.e-6_rp) stop 5
    call axis%SizeFontRelativeToAxisOn()
    if (.not.axis%GetSizeFontRelativeToAxis()) stop 6
    call axis%SizeFontRelativeToAxisOff()
    if (axis%GetSizeFontRelativeToAxis()) stop 7
    call axis%UseFontSizeFromPropertyOn()
    if (.not.axis%GetUseFontSizeFromProperty()) stop 8
    call axis%UseFontSizeFromPropertyOff()
    if (axis%GetUseFontSizeFromProperty()) stop 9
    call prop%New()
    call prop%SetFontSize(23_ip)
    call axis%SetTitleTextProperty(prop)
    call axis%GetTitleTextProperty(retained)
    if (retained%GetFontSize()/=23_ip) stop 10
    call prop%Delete()
    call axis%GetLabelTextProperty(prop)
    call prop%SetFontSize(17_ip)
    call axis%SetLabelTextProperty(prop)
    call axis%SetRange([0.0_rp,100.0_rp])
    call axis%AdjustLabelsOff()
    call axis%SnapLabelsToGridOff()
    call axis%SetNumberOfLabels(11_ip)
    call axis%GetAdjustedRange(r)
    if (any(abs(r-[0.0_rp,100.0_rp])>1.e-6_rp)) stop 11
    if (axis%GetAdjustedNumberOfLabels()/=11_ip) stop 12
    call axis%Delete()
    if (retained%GetFontSize()/=23_ip) stop 13
    if (prop%GetFontSize()/=17_ip) stop 14
    call retained%Delete()
    call prop%Delete()
    print *, 'AXIS_ACTOR2D_STYLE_PASS'
end program
