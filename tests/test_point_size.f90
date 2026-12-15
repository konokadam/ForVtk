program test_point_size
    use vtk_precision_m, only: rp
    use vtkActor_m, only: vtkActor
    use vtkProperty_m, only: vtkProperty, VTK_POINTS, VTK_SURFACE
    implicit none

    type(vtkActor) :: first, second
    type(vtkProperty) :: a, b
    real(rp), parameter :: sizes(3) = [1._rp, 3.5_rp, 5._rp]
    integer :: i

    call first%New()
    call second%New()
    call first%GetProperty(a)
    call second%GetProperty(b)
    call b%SetPointSize(2._rp)
    call a%SetLineWidth(2.5_rp)

    do i = 1, size(sizes)
        call a%SetRepresentationToPoints()
        call a%SetPointSize(sizes(i))
        call verify(sizes(i))
        call a%SetRepresentationToSurface()
        if (a%GetRepresentation() /= VTK_SURFACE) error stop 'Surface mode'
        call verify(sizes(i))
        call a%SetRepresentationToPoints()
        if (a%GetRepresentation() /= VTK_POINTS) error stop 'Point mode'
        call verify(sizes(i))
    end do
    call a%Delete()
    call first%GetProperty(a)
    call verify(5._rp)
    call a%Delete()
    call b%Delete()
    call first%Delete()
    call second%Delete()
    print *, 'POINT_SIZE01_PASS sizes=1,3.5,5 actors=2 width=2.5'

contains
    subroutine verify(expected)
        real(rp), intent(in) :: expected
        real(rp), parameter :: tol = 1.e-6_rp

        if (.not. (abs(a%GetPointSize()-expected) <= tol)) error stop 'Point size'
        if (.not. (abs(b%GetPointSize()-2._rp) <= tol)) error stop 'Second actor'
        if (.not. (abs(a%GetLineWidth()-2.5_rp) <= tol)) error stop 'Line width'
    end subroutine
end program
