program test_polar_axes_geometry
    use vtk_precision_m, only: rp
    use vtkPolarAxesActor_m, only: vtkPolarAxesActor
    implicit none
    type(vtkPolarAxesActor) :: polar
    real(rp) :: a3(3), a2(2), r

    call polar%New()
    call polar%SetPole([1.0_rp, 2.0_rp, 3.0_rp])
    call polar%SetRange([10.0_rp, 90.0_rp])
    call polar%SetMaximumRadius(4.0_rp)
    call polar%SetMinimumRadius(0.25_rp)
    call polar%SetMaximumAngle(120.0_rp)
    call polar%SetMinimumAngle(15.0_rp)

    call polar%GetPole(a3)
    if (any(abs(a3 - [1.0_rp, 2.0_rp, 3.0_rp]) > 1.0e-10_rp )) stop 1
    call polar%GetRange(a2)
    if (any(abs(a2 - [10.0_rp, 90.0_rp]) > 1.0e-10_rp )) stop 2
    call polar%GetMinimumRadius(r)
    if (abs(r - 0.25_rp) > 1.0e-10_rp) stop 3
    call polar%GetMaximumRadius(r)
    if (abs(r - 4.0_rp) > 1.0e-10_rp) stop 4
    call polar%GetMinimumAngle(r)
    if (abs(r - 15.0_rp) > 1.0e-10_rp) stop 5
    call polar%GetMaximumAngle(r)
    if (abs(r - 120.0_rp) > 1.0e-10_rp) stop 6
    call polar%Delete()
    print *, 'POLAR_AXES_GEOMETRY_PASS'
end program
