program test_plane_basic
    use vtkPlane_m, only: vtkPlane
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtk_precision_m, only: rp
    implicit none
    type(vtkPlane) :: plane
    real(rp) :: v(3)

    call plane%New()
    call plane%SetOrigin([1.0_rp, 2.0_rp, 3.0_rp])
    call plane%SetNormal([1.0_rp, 0.0_rp, 0.0_rp])
    call plane%GetOrigin(v)
    if (any(abs(v-[1.0_rp,2.0_rp,3.0_rp]) > 1.e-6_rp)) stop 1
    call plane%GetNormal(v)
    if (any(abs(v-[1.0_rp,0.0_rp,0.0_rp]) > 1.e-6_rp)) stop 2
    call check_function(plane)
    call plane%Delete()
    print *, 'PLANE_BASIC_PASS'
contains
    subroutine check_function(f)
        class(vtkImplicitFunction), intent(in) :: f
        real(rp) :: g(3)

        if (abs(f%FunctionValue([3.0_rp,2.0_rp,3.0_rp])-2.0_rp) > 1.e-6_rp) stop 3
        if (abs(f%FunctionValue([0.0_rp,2.0_rp,3.0_rp])+1.0_rp) > 1.e-6_rp) stop 4
        if (abs(f%FunctionValue([1.0_rp,2.0_rp,3.0_rp])) > 1.e-6_rp) stop 5
        call f%FunctionGradient([3.0_rp,2.0_rp,3.0_rp],g)
        if (any(abs(g-[1.0_rp,0.0_rp,0.0_rp]) > 1.e-6_rp)) stop 6
    end subroutine
end program
