program test_background_alpha
    use vtk_precision_m, only: rp
    use vtkRenderer_m, only: vtkRenderer
    implicit none

    type(vtkRenderer) :: renderer
    real(rp), parameter :: rgb(3) = [0.125_rp, 0.25_rp, 0.5_rp]

    call renderer%New()
    if (renderer%GetBackgroundAlpha() /= 0.0_rp) error stop 1
    if (renderer%GetBackgroundAlphaMinValue() /= 0.0_rp) error stop 2
    if (renderer%GetBackgroundAlphaMaxValue() /= 1.0_rp) error stop 3
    call renderer%SetBackground(rgb)
    call renderer%SetBackground2(1.0_rp-rgb)
    call renderer%GradientBackgroundOn()

    call renderer%SetBackgroundAlpha(0.5_rp)
    if (renderer%GetBackgroundAlpha() /= 0.5_rp) error stop 4
    call renderer%SetBackgroundAlpha(-0.5_rp)
    if (renderer%GetBackgroundAlpha() /= 0.0_rp) error stop 5
    call renderer%SetBackgroundAlpha(1.5_rp)
    if (renderer%GetBackgroundAlpha() /= 1.0_rp) error stop 6
    if (any(renderer%GetBackground() /= rgb)) error stop 7
    if (any(renderer%GetBackground2() /= 1.0_rp-rgb)) error stop 8
    if (.not. renderer%GetGradientBackground()) error stop 9

    call renderer%Delete()
    call renderer%SetBackgroundAlpha(0.5_rp)
    if (renderer%GetBackgroundAlpha() /= 0.0_rp) error stop 10
    if (renderer%GetBackgroundAlphaMinValue() /= 0.0_rp) error stop 11
    if (renderer%GetBackgroundAlphaMaxValue() /= 0.0_rp) error stop 12
    print '(A)', 'BG05_ALPHA_PASS'
end program
