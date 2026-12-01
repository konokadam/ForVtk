program test_assignment_stress
    use iso_c_binding, only: c_double, c_long_long
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none

    integer :: iteration

    do iteration = 1, 100
        call exercise_points(iteration)
        call exercise_grid(iteration)
    end do

    print '(A)', 'RC4_ASSIGNMENT_STRESS_PASS'

contains

    subroutine exercise_points(iteration)
        integer, intent(in) :: iteration
        type(vtkPoints) :: original, copy_a, copy_b
        real(c_double) :: actual(3), expected(3)
        integer(c_long_long) :: point_id
        logical :: ok

        expected = [real(iteration, c_double), 2.0_c_double, 3.0_c_double]
        call original%New()
        point_id = original%InsertNextPoint(expected)
        if (point_id /= 0_c_long_long) error stop 11

        copy_a = original
        copy_b = copy_a
        copy_b = copy_b
        call original%Delete()
        call copy_a%Delete()

        if (copy_b%GetNumberOfPoints() /= 1_c_long_long) error stop 12
        call copy_b%GetPoint(0_c_long_long, actual, ok)
        if (.not. ok) error stop 13
        if (any(abs(actual - expected) > 1.0e-12_c_double)) error stop 14

        call copy_b%Delete()
    end subroutine exercise_points

    subroutine exercise_grid(iteration)
        integer, intent(in) :: iteration
        type(vtkPoints) :: points
        type(vtkUnstructuredGrid) :: original, copy_a, copy_b
        integer(c_long_long) :: point_id

        call points%New()
        point_id = points%InsertNextPoint([real(iteration, c_double), 0.0_c_double, 0.0_c_double])
        if (point_id /= 0_c_long_long) error stop 21

        call original%New()
        call original%SetPoints(points)
        copy_a = original
        copy_b = copy_a
        copy_a = copy_a
        call original%Delete()
        call copy_a%Delete()
        call points%Delete()

        if (copy_b%GetNumberOfPoints() /= 1_c_long_long) error stop 22
        call copy_b%Delete()
    end subroutine exercise_grid

end program test_assignment_stress
