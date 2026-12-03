program test_axis_actor_options
    use vtkAxisActor_m
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkAxisActor) :: axis
    logical :: b
    integer(ip) :: i
    real(rp) :: r

    call axis%New()
    call axis%AxisVisibilityOn()
    call axis%GetAxisVisibility(b)
    if (.not. b) stop 1
    call axis%AxisVisibilityOff()
    call axis%GetAxisVisibility(b)
    if (b) stop 2
    call axis%TickVisibilityOn()
    call axis%GetTickVisibility(b)
    if (.not. b) stop 1
    call axis%TickVisibilityOff()
    call axis%GetTickVisibility(b)
    if (b) stop 2
    call axis%LabelVisibilityOn()
    call axis%GetLabelVisibility(b)
    if (.not. b) stop 1
    call axis%LabelVisibilityOff()
    call axis%GetLabelVisibility(b)
    if (b) stop 2
    call axis%TitleVisibilityOn()
    call axis%GetTitleVisibility(b)
    if (.not. b) stop 1
    call axis%TitleVisibilityOff()
    call axis%GetTitleVisibility(b)
    if (b) stop 2
    call axis%ExponentVisibilityOn()
    call axis%GetExponentVisibility(b)
    if (.not. b) stop 1
    call axis%ExponentVisibilityOff()
    call axis%GetExponentVisibility(b)
    if (b) stop 2
    call axis%MinorTicksVisibleOn()
    call axis%GetMinorTicksVisible(b)
    if (.not. b) stop 1
    call axis%MinorTicksVisibleOff()
    call axis%GetMinorTicksVisible(b)
    if (b) stop 2
    call axis%DrawGridlinesOn()
    call axis%GetDrawGridlines(b)
    if (.not. b) stop 1
    call axis%DrawGridlinesOff()
    call axis%GetDrawGridlines(b)
    if (b) stop 2
    call axis%DrawInnerGridlinesOn()
    call axis%GetDrawInnerGridlines(b)
    if (.not. b) stop 1
    call axis%DrawInnerGridlinesOff()
    call axis%GetDrawInnerGridlines(b)
    if (b) stop 2
    call axis%DrawGridpolysOn()
    call axis%GetDrawGridpolys(b)
    if (.not. b) stop 1
    call axis%DrawGridpolysOff()
    call axis%GetDrawGridpolys(b)
    if (b) stop 2
    call axis%DrawGridlinesOnlyOn()
    call axis%GetDrawGridlinesOnly(b)
    if (.not. b) stop 1
    call axis%DrawGridlinesOnlyOff()
    call axis%GetDrawGridlinesOnly(b)
    if (b) stop 2
    call axis%LogOn()
    call axis%GetLog(b)
    if (.not. b) stop 1
    call axis%LogOff()
    call axis%GetLog(b)
    if (b) stop 2
    call axis%SetAxisType(1_ip)
    call axis%GetAxisType(i)
    if (i /= 1_ip) stop 3
    call axis%SetAxisPosition(1_ip)
    call axis%GetAxisPosition(i)
    if (i /= 1_ip) stop 3
    call axis%SetTickLocation(1_ip)
    call axis%GetTickLocation(i)
    if (i /= 1_ip) stop 3
    call axis%SetDrawGridlinesLocation(1_ip)
    call axis%GetDrawGridlinesLocation(i)
    if (i /= 1_ip) stop 3
    call axis%SetGridlineXLength(2.5_rp)
    call axis%GetGridlineXLength(r)
    if (r /= 2.5_rp) stop 3
    call axis%SetGridlineYLength(2.5_rp)
    call axis%GetGridlineYLength(r)
    if (r /= 2.5_rp) stop 3
    call axis%SetGridlineZLength(2.5_rp)
    call axis%GetGridlineZLength(r)
    if (r /= 2.5_rp) stop 3
    call axis%Delete()
    print *, "AXIS_ACTOR_OPTIONS_PASS"
end program
