program test_clip_shapes_basic
    use vtkBox_m, only: vtkBox
    use vtkSphere_m, only: vtkSphere
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtk_precision_m, only: rp
    implicit none
    type(vtkBox) :: box
    type(vtkSphere) :: sphere
    real(rp) :: bounds(6), center(3), radius, g(3)
    real(rp), parameter :: tol = 1.e-6_rp

    call box%New()
    call box%SetBounds([-1.0_rp,1.0_rp,-2.0_rp,2.0_rp,-3.0_rp,3.0_rp])
    call box%GetBounds(bounds)
    if (any(abs(bounds-[-1.0_rp,1.0_rp,-2.0_rp,2.0_rp,-3.0_rp,3.0_rp]) > tol)) stop 1
    call check_signs(box, [0.0_rp,0.0_rp,0.0_rp], &
        [1.0_rp,0.0_rp,0.0_rp], [2.0_rp,0.0_rp,0.0_rp])
    call box%Delete()

    call sphere%New()
    call sphere%SetCenter([1.0_rp,2.0_rp,3.0_rp])
    call sphere%SetRadius(2.0_rp)
    call sphere%GetCenter(center)
    call sphere%GetRadius(radius)
    if (any(abs(center-[1.0_rp,2.0_rp,3.0_rp]) > tol)) stop 2
    if (abs(radius-2.0_rp) > tol) stop 3
    call check_signs(sphere, center, center+[2.0_rp,0.0_rp,0.0_rp], &
        center+[3.0_rp,0.0_rp,0.0_rp])
    if (abs(sphere%FunctionValue(center)+4.0_rp) > tol) stop 4
    call sphere%FunctionGradient(center+[2.0_rp,0.0_rp,0.0_rp],g)
    if (any(abs(g-[4.0_rp,0.0_rp,0.0_rp]) > tol)) stop 5
    call sphere%Delete()
    print *, 'CLIP_SHAPES_BASIC_PASS'
contains
    subroutine check_signs(f, inside, boundary, outside)
        class(vtkImplicitFunction), intent(in) :: f
        real(rp), intent(in) :: inside(3), boundary(3), outside(3)

        if (f%FunctionValue(inside) >= -tol) stop 6
        if (abs(f%FunctionValue(boundary)) > tol) stop 7
        if (f%FunctionValue(outside) <= tol) stop 8
    end subroutine
end program
