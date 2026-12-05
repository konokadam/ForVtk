program test_polar_axes_visibility
    use vtkPolarAxesActor_m
    implicit none
    type(vtkPolarAxesActor) :: polar
    logical :: flag

    call polar%New()

    call polar%SetPolarAxisVisibility(.true.)
    call polar%GetPolarAxisVisibility(flag)
    if (.not. flag) stop 1
    call polar%PolarAxisVisibilityOff()
    call polar%GetPolarAxisVisibility(flag)
    if (flag) stop 1
    call polar%PolarAxisVisibilityOn()
    call polar%GetPolarAxisVisibility(flag)
    if (.not. flag) stop 1

    call polar%SetPolarTitleVisibility(.true.)
    call polar%GetPolarTitleVisibility(flag)
    if (.not. flag) stop 2
    call polar%PolarTitleVisibilityOff()
    call polar%GetPolarTitleVisibility(flag)
    if (flag) stop 2
    call polar%PolarTitleVisibilityOn()
    call polar%GetPolarTitleVisibility(flag)
    if (.not. flag) stop 2

    call polar%SetPolarLabelVisibility(.true.)
    call polar%GetPolarLabelVisibility(flag)
    if (.not. flag) stop 3
    call polar%PolarLabelVisibilityOff()
    call polar%GetPolarLabelVisibility(flag)
    if (flag) stop 3
    call polar%PolarLabelVisibilityOn()
    call polar%GetPolarLabelVisibility(flag)
    if (.not. flag) stop 3

    call polar%SetPolarTickVisibility(.true.)
    call polar%GetPolarTickVisibility(flag)
    if (.not. flag) stop 4
    call polar%PolarTickVisibilityOff()
    call polar%GetPolarTickVisibility(flag)
    if (flag) stop 4
    call polar%PolarTickVisibilityOn()
    call polar%GetPolarTickVisibility(flag)
    if (.not. flag) stop 4

    call polar%SetAxisTickVisibility(.true.)
    call polar%GetAxisTickVisibility(flag)
    if (.not. flag) stop 5
    call polar%AxisTickVisibilityOff()
    call polar%GetAxisTickVisibility(flag)
    if (flag) stop 5
    call polar%AxisTickVisibilityOn()
    call polar%GetAxisTickVisibility(flag)
    if (.not. flag) stop 5

    call polar%SetAxisMinorTickVisibility(.true.)
    call polar%GetAxisMinorTickVisibility(flag)
    if (.not. flag) stop 6
    call polar%AxisMinorTickVisibilityOff()
    call polar%GetAxisMinorTickVisibility(flag)
    if (flag) stop 6
    call polar%AxisMinorTickVisibilityOn()
    call polar%GetAxisMinorTickVisibility(flag)
    if (.not. flag) stop 6

    call polar%SetArcTickVisibility(.true.)
    call polar%GetArcTickVisibility(flag)
    if (.not. flag) stop 7
    call polar%ArcTickVisibilityOff()
    call polar%GetArcTickVisibility(flag)
    if (flag) stop 7
    call polar%ArcTickVisibilityOn()
    call polar%GetArcTickVisibility(flag)
    if (.not. flag) stop 7

    call polar%SetArcMinorTickVisibility(.true.)
    call polar%GetArcMinorTickVisibility(flag)
    if (.not. flag) stop 8
    call polar%ArcMinorTickVisibilityOff()
    call polar%GetArcMinorTickVisibility(flag)
    if (flag) stop 8
    call polar%ArcMinorTickVisibilityOn()
    call polar%GetArcMinorTickVisibility(flag)
    if (.not. flag) stop 8

    call polar%SetRadialAxesVisibility(.true.)
    call polar%GetRadialAxesVisibility(flag)
    if (.not. flag) stop 9
    call polar%RadialAxesVisibilityOff()
    call polar%GetRadialAxesVisibility(flag)
    if (flag) stop 9
    call polar%RadialAxesVisibilityOn()
    call polar%GetRadialAxesVisibility(flag)
    if (.not. flag) stop 9

    call polar%SetRadialTitleVisibility(.true.)
    call polar%GetRadialTitleVisibility(flag)
    if (.not. flag) stop 10
    call polar%RadialTitleVisibilityOff()
    call polar%GetRadialTitleVisibility(flag)
    if (flag) stop 10
    call polar%RadialTitleVisibilityOn()
    call polar%GetRadialTitleVisibility(flag)
    if (.not. flag) stop 10

    call polar%SetPolarArcsVisibility(.true.)
    call polar%GetPolarArcsVisibility(flag)
    if (.not. flag) stop 11
    call polar%PolarArcsVisibilityOff()
    call polar%GetPolarArcsVisibility(flag)
    if (flag) stop 11
    call polar%PolarArcsVisibilityOn()
    call polar%GetPolarArcsVisibility(flag)
    if (.not. flag) stop 11

    call polar%SetArcTicksOriginToPolarAxis(.true.)
    call polar%GetArcTicksOriginToPolarAxis(flag)
    if (.not. flag) stop 12
    call polar%ArcTicksOriginToPolarAxisOff()
    call polar%GetArcTicksOriginToPolarAxis(flag)
    if (flag) stop 12
    call polar%ArcTicksOriginToPolarAxisOn()
    call polar%GetArcTicksOriginToPolarAxis(flag)
    if (.not. flag) stop 12

    call polar%SetRadialAxesOriginToPolarAxis(.true.)
    call polar%GetRadialAxesOriginToPolarAxis(flag)
    if (.not. flag) stop 13
    call polar%RadialAxesOriginToPolarAxisOff()
    call polar%GetRadialAxesOriginToPolarAxis(flag)
    if (flag) stop 13
    call polar%RadialAxesOriginToPolarAxisOn()
    call polar%GetRadialAxesOriginToPolarAxis(flag)
    if (.not. flag) stop 13

    call polar%Delete()
    print *, "POLAR_AXES_VISIBILITY_PASS"
end program
