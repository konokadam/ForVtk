program test_clip_boolean_basic
    use vtkImplicitBoolean_m
    use vtkSphere_m, only: vtkSphere
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkImplicitBoolean) :: region
    type(vtkSphere) :: a, b
    integer(ip) :: mode
    real(rp), parameter :: p(3) = [-1.0_rp,0.0_rp,0.0_rp]
    real(rp), parameter :: tol = 1.e-6_rp

    call a%New()
    call b%New()
    call a%SetCenter(p)
    call b%SetCenter(-p)
    call a%SetRadius(1.5_rp)
    call b%SetRadius(1.5_rp)
    call region%New()
    call region%AddFunction(a)
    call region%AddFunction(b)
    call region%SetOperationTypeToUnion()
    call region%GetOperationType(mode)
    if (mode /= VTK_UNION) stop 1
    if (abs(region%FunctionValue(p)+2.25_rp)>tol) stop 2
    call region%SetOperationTypeToIntersection()
    if (abs(region%FunctionValue(p)-1.75_rp)>tol) stop 3
    call region%SetOperationTypeToDifference()
    if (abs(region%FunctionValue(p)+1.75_rp)>tol) stop 4
    call region%SetOperationTypeToUnionOfMagnitudes()
    if (abs(region%FunctionValue(p)-1.75_rp)>tol) stop 5
    call region%SetOperationType(VTK_UNION)
    call region%RemoveFunction(a)
    if (abs(region%FunctionValue(p)-1.75_rp)>tol) stop 6
    call a%Delete()
    call b%Delete()
    if (abs(region%FunctionValue(p)-1.75_rp)>tol) stop 7
    call region%Delete()
    print *, 'CLIP_BOOLEAN_BASIC_PASS'
end program
