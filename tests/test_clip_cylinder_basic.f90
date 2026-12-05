program test_clip_cylinder_basic
    use vtkCylinder_m, only: vtkCylinder
    use vtk_precision_m, only: rp
    implicit none
    type(vtkCylinder) :: cylinder
    real(rp) :: center(3), axis(3), radius, g(3)
    real(rp), parameter :: tol = 1.e-6_rp

    call cylinder%New()
    call cylinder%SetCenter([1.0_rp, 2.0_rp, 3.0_rp])
    call cylinder%SetAxis([0.0_rp, 0.0_rp, 1.0_rp])
    call cylinder%SetRadius(2.0_rp)
    call cylinder%GetCenter(center)
    call cylinder%GetAxis(axis)
    call cylinder%GetRadius(radius)
    if (any(abs(center-[1.0_rp,2.0_rp,3.0_rp]) > tol)) stop 1
    if (any(abs(axis-[0.0_rp,0.0_rp,1.0_rp]) > tol)) stop 2
    if (abs(radius-2.0_rp) > tol) stop 3
    if (abs(cylinder%FunctionValue(center)+4.0_rp) > tol) stop 4
    if (abs(cylinder%FunctionValue(center+[0.0_rp,0.0_rp,10.0_rp])+4.0_rp) > tol) stop 5
    if (abs(cylinder%FunctionValue(center+[2.0_rp,0.0_rp,0.0_rp])) > tol) stop 6
    if (abs(cylinder%FunctionValue(center+[3.0_rp,0.0_rp,0.0_rp])-5.0_rp) > tol) stop 7
    call cylinder%FunctionGradient(center+[2.0_rp,0.0_rp,5.0_rp], g)
    if (any(abs(g-[4.0_rp,0.0_rp,0.0_rp]) > tol)) stop 8
    call cylinder%Delete()
    print *, 'CLIP_CYLINDER_BASIC_PASS'
end program
