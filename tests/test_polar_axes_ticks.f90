program test_polar_axes_ticks
    use vtk_precision_m, only: rp
    use vtkPolarAxesActor_m, only: vtkPolarAxesActor
    implicit none
    type(vtkPolarAxesActor) :: polar
    real(rp) :: v

    call polar%New()

    call polar%SetArcMajorTickSize(1.5_rp)
    call polar%GetArcMajorTickSize(v)
    if (abs(v - 1.5_rp) > 1.e-10_rp) stop 1

    call polar%SetPolarAxisMajorTickSize(1.5_rp)
    call polar%GetPolarAxisMajorTickSize(v)
    if (abs(v - 1.5_rp) > 1.e-10_rp) stop 2

    call polar%SetLastRadialAxisMajorTickSize(1.5_rp)
    call polar%GetLastRadialAxisMajorTickSize(v)
    if (abs(v - 1.5_rp) > 1.e-10_rp) stop 3

    call polar%SetPolarAxisTickRatioSize(0.4_rp)
    call polar%GetPolarAxisTickRatioSize(v)
    if (abs(v - 0.4_rp) > 1.e-10_rp) stop 4

    call polar%SetLastAxisTickRatioSize(0.4_rp)
    call polar%GetLastAxisTickRatioSize(v)
    if (abs(v - 0.4_rp) > 1.e-10_rp) stop 5

    call polar%SetArcTickRatioSize(0.4_rp)
    call polar%GetArcTickRatioSize(v)
    if (abs(v - 0.4_rp) > 1.e-10_rp) stop 6

    call polar%SetTickRatioRadiusSize(0.4_rp)
    call polar%GetTickRatioRadiusSize(v)
    if (abs(v - 0.4_rp) > 1.e-10_rp) stop 7

    call polar%SetPolarAxisMajorTickThickness(1.5_rp)
    call polar%GetPolarAxisMajorTickThickness(v)
    if (abs(v - 1.5_rp) > 1.e-10_rp) stop 8

    call polar%SetLastRadialAxisMajorTickThickness(1.5_rp)
    call polar%GetLastRadialAxisMajorTickThickness(v)
    if (abs(v - 1.5_rp) > 1.e-10_rp) stop 9

    call polar%SetArcMajorTickThickness(1.5_rp)
    call polar%GetArcMajorTickThickness(v)
    if (abs(v - 1.5_rp) > 1.e-10_rp) stop 10

    call polar%SetPolarAxisTickRatioThickness(0.4_rp)
    call polar%GetPolarAxisTickRatioThickness(v)
    if (abs(v - 0.4_rp) > 1.e-10_rp) stop 11

    call polar%SetLastAxisTickRatioThickness(0.4_rp)
    call polar%GetLastAxisTickRatioThickness(v)
    if (abs(v - 0.4_rp) > 1.e-10_rp) stop 12

    call polar%SetArcTickRatioThickness(0.4_rp)
    call polar%GetArcTickRatioThickness(v)
    if (abs(v - 0.4_rp) > 1.e-10_rp) stop 13

    call polar%SetRatio(0.4_rp)
    call polar%GetRatio(v)
    if (abs(v - 0.4_rp) > 1.e-10_rp) stop 14
    call polar%Delete()
    print *, 'POLAR_AXES_TICKS_PASS'
end program
