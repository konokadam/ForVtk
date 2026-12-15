program test_property_lighting
    use vtk_precision_m, only: rp
    use vtkActor_m, only: vtkActor
    use vtkProperty_m, only: vtkProperty
    implicit none

    type(vtkActor) :: a, b
    type(vtkProperty) :: first, second

    call a%New()
    call b%New()
    call a%GetProperty(first)
    call b%GetProperty(second)
    call second%SetLighting(.false.)
    call second%SetSpecular(0.125_rp)
    call second%SetSpecularPower(4._rp)

    call first%SetAmbient(0.25_rp)
    call first%SetDiffuse(0.5_rp)
    call first%SetPointSize(3.5_rp)
    call first%SetSpecular(0.375_rp)
    call first%SetSpecularPower(31.5_rp)
    call first%SetLighting(.true.)
    call check_state(.true.)
    call first%LightingOff()
    call check_state(.false.)
    call first%LightingOn()
    call check_state(.true.)
    call first%Delete()
    call a%GetProperty(first)
    call a%Delete()
    call check_state(.true.)

    ! Leave range enforcement to the native VTK setters.
    call first%SetSpecular(2._rp)
    call first%SetSpecularPower(200._rp)
    call check(first%GetSpecular(), 1._rp)
    call check(first%GetSpecularPower(), 128._rp)
    call first%Delete()
    call second%Delete()
    call b%Delete()
    print *, 'LIGHTING01_PASS actors=2 states=1,0,1 retained=1 limits=1'

contains
    subroutine check_state(enabled)
        logical, intent(in) :: enabled

        if (first%GetLighting() .neqv. enabled) error stop 'Lighting'
        if (second%GetLighting()) error stop 'Actor independence'
        call check(first%GetSpecular(), 0.375_rp)
        call check(first%GetSpecularPower(), 31.5_rp)
        call check(first%GetAmbient(), 0.25_rp)
        call check(first%GetDiffuse(), 0.5_rp)
        call check(first%GetPointSize(), 3.5_rp)
        call check(second%GetSpecular(), 0.125_rp)
        call check(second%GetSpecularPower(), 4._rp)
    end subroutine

    subroutine check(value, expected)
        real(rp), intent(in) :: value, expected
        if (.not. (abs(value-expected) <= 1.e-6_rp)) error stop 'Property value'
    end subroutine
end program
