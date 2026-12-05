program test_polar_axes_labels
    use vtkPolarAxesActor_m
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkPolarAxesActor) :: polar
    real(rp) :: r, pair(2)
    integer(ip) :: i
    logical :: flag
    character(len=:), allocatable :: text

    call polar%New()
    call polar%SetScreenSize(14.0_rp)
    call polar%GetScreenSize(r)
    if (abs(r-14.0_rp) > 1.e-10_rp) stop 1

    call polar%SetPolarLabelOffset(8.0_rp)
    call polar%GetPolarLabelOffset(r)
    if (abs(r-8.0_rp) > 1.e-10_rp) stop 2

    call polar%SetPolarExponentOffset(12.0_rp)
    call polar%GetPolarExponentOffset(r)
    if (abs(r-12.0_rp) > 1.e-10_rp) stop 3

    call polar%SetPolarTitleOffset([4.0_rp, 6.0_rp])
    call polar%GetPolarTitleOffset(pair)
    if (any(abs(pair-[4.0_rp, 6.0_rp]) > 1.e-10_rp)) stop 4

    call polar%SetRadialTitleOffset([5.0_rp, 7.0_rp])
    call polar%GetRadialTitleOffset(pair)
    if (any(abs(pair-[5.0_rp, 7.0_rp]) > 1.e-10_rp)) stop 5

    call polar%SetRadialUnits(.false.)
    call polar%GetRadialUnits(flag)
    if (flag .neqv. .false.) stop 6

    call polar%SetPolarAxisTitleLocation(1_ip)
    call polar%GetPolarAxisTitleLocation(i)
    if (i /= 1_ip) stop 7

    call polar%SetRadialAxisTitleLocation(1_ip)
    call polar%GetRadialAxisTitleLocation(i)
    if (i /= 1_ip) stop 8

    call polar%SetExponentLocation(2_ip)
    call polar%GetExponentLocation(i)
    if (i /= 2_ip) stop 9

    call polar%SetTickLocation(2_ip)
    call polar%GetTickLocation(i)
    if (i /= 2_ip) stop 10

    call polar%SetSmallestVisiblePolarAngle(2.0_rp)
    call polar%GetSmallestVisiblePolarAngle(r)
    if (abs(r-2.0_rp) > 1.e-10_rp) stop 11

    call polar%SetPolarAxisTitle('Radius')
    call polar%GetPolarAxisTitle(text)
    if (text /= 'Radius') stop 12

    call polar%SetPolarLabelFormat('{:.2f}')
    call polar%GetPolarLabelFormat(text)
    if (text /= '{:.2f}') stop 13

    call polar%SetRadialAngleFormat('{:.1f}')
    call polar%GetRadialAngleFormat(text)
    if (text /= '{:.1f}') stop 14
    call polar%Delete()
    print *, 'POLAR_AXES_LABELS_PASS'
end program
