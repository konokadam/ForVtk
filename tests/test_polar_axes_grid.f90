program test_polar_axes_grid
    use vtkPolarAxesActor_m
    use vtk_precision_m, only: rp, id
    implicit none
    type(vtkPolarAxesActor) :: polar
    integer(id) :: count
    real(rp) :: value
    logical :: flag

    call polar%New()

    call polar%SetRequestedNumberOfRadialAxes(7_id)
    call polar%GetRequestedNumberOfRadialAxes(count)
    if (count /= 7_id) stop 1
    call polar%SetRequestedNumberOfPolarAxes(7_id)
    call polar%GetRequestedNumberOfPolarAxes(count)
    if (count /= 7_id) stop 2
    call polar%SetDeltaRangeMajor(3.0_rp)
    call polar%GetDeltaRangeMajor(value)
    if (value /= 3.0_rp) stop 3
    call polar%SetDeltaRangeMinor(4.0_rp)
    call polar%GetDeltaRangeMinor(value)
    if (value /= 4.0_rp) stop 4
    call polar%SetRequestedDeltaRangePolarAxes(5.0_rp)
    call polar%GetRequestedDeltaRangePolarAxes(value)
    if (value /= 5.0_rp) stop 5
    call polar%SetDeltaAngleMajor(6.0_rp)
    call polar%GetDeltaAngleMajor(value)
    if (value /= 6.0_rp) stop 6
    call polar%SetDeltaAngleMinor(7.0_rp)
    call polar%GetDeltaAngleMinor(value)
    if (value /= 7.0_rp) stop 7
    call polar%SetRequestedDeltaAngleRadialAxes(8.0_rp)
    call polar%GetRequestedDeltaAngleRadialAxes(value)
    if (value /= 8.0_rp) stop 8
    call polar%DrawRadialGridlinesOn()
    call polar%GetDrawRadialGridlines(flag)
    if (.not. flag) stop 9
    call polar%DrawRadialGridlinesOff()
    call polar%GetDrawRadialGridlines(flag)
    if (flag) stop 9
    call polar%DrawPolarArcsGridlinesOn()
    call polar%GetDrawPolarArcsGridlines(flag)
    if (.not. flag) stop 10
    call polar%DrawPolarArcsGridlinesOff()
    call polar%GetDrawPolarArcsGridlines(flag)
    if (flag) stop 10
    call polar%AxisTickMatchesPolarAxesOn()
    call polar%GetAxisTickMatchesPolarAxes(flag)
    if (.not. flag) stop 11
    call polar%AxisTickMatchesPolarAxesOff()
    call polar%GetAxisTickMatchesPolarAxes(flag)
    if (flag) stop 11
    call polar%ArcTickMatchesRadialAxesOn()
    call polar%GetArcTickMatchesRadialAxes(flag)
    if (.not. flag) stop 12
    call polar%ArcTickMatchesRadialAxesOff()
    call polar%GetArcTickMatchesRadialAxes(flag)
    if (flag) stop 12
    call polar%LogOn()
    call polar%GetLog(flag)
    if (.not. flag) stop 13
    call polar%LogOff()
    call polar%GetLog(flag)
    if (flag) stop 13

    call polar%Delete()
    print *, 'POLAR_AXES_GRID_PASS'
end program
