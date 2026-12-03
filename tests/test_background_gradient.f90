program test_background_gradient
    use vtk_precision_m, only: ip, rp
    use vtkRenderer_m
    implicit none

    type(vtkRenderer) :: renderer
    integer(ip), parameter :: modes(4) = [ &
        VTK_GRADIENT_VERTICAL, VTK_GRADIENT_HORIZONTAL, &
        VTK_GRADIENT_RADIAL_VIEWPORT_FARTHEST_SIDE, &
        VTK_GRADIENT_RADIAL_VIEWPORT_FARTHEST_CORNER ]
    integer :: i
    real(rp), parameter :: rgb(3) = [0.125_rp, 0.25_rp, 0.5_rp]

    call renderer%New()
    if (renderer%GetGradientBackground()) error stop 1
    if (.not. renderer%GetDitherGradient()) error stop 2
    if (renderer%GetGradientMode() /= modes(1)) error stop 3
    call renderer%SetBackground(rgb)
    call renderer%SetBackground2(1.0_rp-rgb)
    call renderer%SetGradientBackground(.false.)
    if (renderer%GetGradientBackground()) error stop 4
    call renderer%SetGradientBackground(.true.)
    if (.not. renderer%GetGradientBackground()) error stop 4
    call renderer%GradientBackgroundOff()
    if (renderer%GetGradientBackground()) error stop 4
    call renderer%GradientBackgroundOn()
    if (.not. renderer%GetGradientBackground()) error stop 4
    call renderer%SetDitherGradient(.false.)
    if (renderer%GetDitherGradient()) error stop 4
    call renderer%SetDitherGradient(.true.)
    if (.not. renderer%GetDitherGradient()) error stop 4
    call renderer%DitherGradientOff()
    if (renderer%GetDitherGradient()) error stop 4
    call renderer%DitherGradientOn()
    if (.not. renderer%GetDitherGradient()) error stop 4

    do i = 1, size(modes)
        if (modes(i) /= int(i-1,ip)) error stop 5
        call renderer%SetGradientMode(modes(i))
        if (renderer%GetGradientMode() /= modes(i)) error stop 6
    end do
    call renderer%SetGradientMode(-1_ip)
    if (renderer%GetGradientMode() /= modes(4)) error stop 7
    call renderer%SetGradientMode(4_ip)
    if (renderer%GetGradientMode() /= modes(4)) error stop 8
    if (any(renderer%GetBackground() /= rgb)) error stop 9
    if (any(renderer%GetBackground2() /= 1.0_rp-rgb)) error stop 10

    call renderer%Delete()
    call renderer%GradientBackgroundOn()
    call renderer%DitherGradientOn()
    call renderer%SetGradientMode(modes(1))
    if (renderer%GetGradientBackground()) error stop 11
    if (renderer%GetDitherGradient()) error stop 12
    if (renderer%GetGradientMode() /= -1_ip) error stop 13
    print '(A)', 'BG04_GRADIENT_PASS'
end program
