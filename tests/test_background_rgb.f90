program test_background_rgb
    use vtk_precision_m, only: rp
    use vtkRenderer_m, only: vtkRenderer
    implicit none

    type(vtkRenderer) :: renderer
    real(rp) :: first(3), second(3), saved(3)
    real(rp), parameter :: tol = max(16.0_rp * epsilon(1.0_rp), 1.0e-14_rp)

    first = [0.125_rp, 0.25_rp, 0.5_rp]
    second = [0.75_rp, 0.5_rp, 0.25_rp]
    call renderer%New()

    call renderer%SetBackground(first(1), first(2), first(3))
    call renderer%SetBackground2(second)
    call check(renderer%GetBackground(), first)
    call check(renderer%GetBackground2(), second)
    saved = renderer%GetBackground()

    call renderer%SetBackground(second)
    call renderer%SetBackground2(first(1), first(2), first(3))
    call check(renderer%GetBackground(), second)
    call check(renderer%GetBackground2(), first)
    call check(saved, first)
    saved = 0.0_rp
    call check(renderer%GetBackground(), second)

    call renderer%Delete()
    call check(renderer%GetBackground(), [0.0_rp, 0.0_rp, 0.0_rp])
    call check(renderer%GetBackground2(), [0.0_rp, 0.0_rp, 0.0_rp])
    print '(A)', 'BG03_RGB_PASS'
contains
    subroutine check(actual, expected)
        real(rp), intent(in) :: actual(3), expected(3)
        if (.not. all(abs(actual-expected) <= tol)) error stop 2
    end subroutine
end program
