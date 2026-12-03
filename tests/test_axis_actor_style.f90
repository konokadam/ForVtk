program test_axis_actor_style
    use iso_c_binding, only: c_associated
    use vtkAxisActor_m
    use vtkProperty_m, only: vtkProperty
    use vtkTextProperty_m, only: vtkTextProperty
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkAxisActor) :: axis
    type(vtkProperty) :: prop
    type(vtkTextProperty) :: tp
    character(:), allocatable :: s
    integer(ip) :: i

    call axis%New()
    call axis%SetTitle("Distance (m)")
    call axis%GetTitle(s)
    print *, 'TITLE actual=[', s, '], length=', len(s)
    if (s /= "Distance (m)") stop 11
    call axis%SetLabelFormat("{:.2f}")
    call axis%GetLabelFormat(s)
    print *, 'LABEL_FORMAT actual=[', s, '], length=', len(s)
    if (s /= "{:.2f}") stop 12

    ! Legacy printf syntax may be normalized by native VTK.
    call axis%SetLabelFormat("%.2f")
    call axis%GetLabelFormat(s)
    print *, 'LEGACY_LABEL_FORMAT actual=[', s, ']'
    if (s /= "{0:.2f}") stop 13
    call axis%GetTitleTextProperty(tp)
    if (.not. c_associated(tp%GetInternalHandle())) stop 21
    call axis%SetTitleTextProperty(tp)
    call axis%GetLabelTextProperty(tp)
    if (.not. c_associated(tp%GetInternalHandle())) stop 22
    call axis%SetLabelTextProperty(tp)
    call axis%GetAxisLinesProperty(prop)
    if (.not. c_associated(prop%GetInternalHandle())) stop 23
    call axis%SetAxisLinesProperty(prop)
    call axis%GetAxisMainLineProperty(prop)
    if (.not. c_associated(prop%GetInternalHandle())) stop 24
    call axis%SetAxisMainLineProperty(prop)
    call axis%GetAxisMajorTicksProperty(prop)
    if (.not. c_associated(prop%GetInternalHandle())) stop 25
    call axis%SetAxisMajorTicksProperty(prop)
    call axis%GetAxisMinorTicksProperty(prop)
    if (.not. c_associated(prop%GetInternalHandle())) stop 26
    call axis%SetAxisMinorTicksProperty(prop)
    call axis%GetGridlinesProperty(prop)
    if (.not. c_associated(prop%GetInternalHandle())) stop 27
    call axis%SetGridlinesProperty(prop)
    call axis%GetInnerGridlinesProperty(prop)
    if (.not. c_associated(prop%GetInternalHandle())) stop 28
    call axis%SetInnerGridlinesProperty(prop)
    call axis%GetGridpolysProperty(prop)
    if (.not. c_associated(prop%GetInternalHandle())) stop 29
    call axis%SetGridpolysProperty(prop)
    call axis%SetAxisTypeToX()
    call axis%GetAxisType(i)
    if (i /= VTK_AXIS_TYPE_X) stop 30
    call axis%SetAxisTypeToY()
    call axis%GetAxisType(i)
    if (i /= VTK_AXIS_TYPE_Y) stop 31
    call axis%SetAxisTypeToZ()
    call axis%GetAxisType(i)
    if (i /= VTK_AXIS_TYPE_Z) stop 32
    call axis%SetAxisPositionToMinMin()
    call axis%GetAxisPosition(i)
    if (i /= VTK_AXIS_POS_MINMIN) stop 33
    call axis%SetAxisPositionToMinMax()
    call axis%GetAxisPosition(i)
    if (i /= VTK_AXIS_POS_MINMAX) stop 34
    call axis%SetAxisPositionToMaxMax()
    call axis%GetAxisPosition(i)
    if (i /= VTK_AXIS_POS_MAXMAX) stop 35
    call axis%SetAxisPositionToMaxMin()
    call axis%GetAxisPosition(i)
    if (i /= VTK_AXIS_POS_MAXMIN) stop 36
    call axis%SetTickLocationToInside()
    call axis%GetTickLocation(i)
    if (i /= VTK_TICKS_INSIDE) stop 37
    call axis%SetTickLocationToOutside()
    call axis%GetTickLocation(i)
    if (i /= VTK_TICKS_OUTSIDE) stop 38
    call axis%SetTickLocationToBoth()
    call axis%GetTickLocation(i)
    if (i /= VTK_TICKS_BOTH) stop 39
    call axis%GetAxisMainLineProperty(prop)
    call prop%SetLineWidth(3.0_rp)
    call axis%GetTitleTextProperty(tp)
    call tp%SetFontSize(19_ip)
    call axis%Delete()
    if (abs(prop%GetLineWidth()-3.0_rp)>1.e-6_rp) stop 40
    i = tp%GetFontSize()
    if (i /= 19_ip) stop 41
    call prop%Delete()
    call tp%Delete()
    print *, "AXIS_ACTOR_STYLE_PASS"
end program
