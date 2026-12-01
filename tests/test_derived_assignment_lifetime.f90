program test_derived_assignment_lifetime
    use iso_c_binding, only: c_double, c_long_long
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none

    type(vtkPoints) :: survivor
    type(vtkUnstructuredGrid) :: grid_survivor
    real(c_double) :: xyz(3)
    logical :: ok

    call points_scope(survivor)
    if (survivor%GetNumberOfPoints() /= 1_c_long_long) error stop 21
    call survivor%GetPoint(0_c_long_long, xyz, ok)
    if (.not. ok) error stop 22
    if (any(abs(xyz - [7.0_c_double, 8.0_c_double, 9.0_c_double]) > 1.0e-12_c_double)) error stop 23

    call grid_scope(grid_survivor)
    if (grid_survivor%GetNumberOfPoints() /= 1_c_long_long) error stop 24

    call survivor%Delete()
    call grid_survivor%Delete()
    print '(A)', 'RC4_DERIVED_ASSIGNMENT_LIFETIME_PASS'

contains

    subroutine points_scope(result_points)
        type(vtkPoints), intent(inout) :: result_points
        type(vtkPoints) :: local_points
        integer(c_long_long) :: point_id

        call local_points%New()
        point_id = local_points%InsertNextPoint([7.0_c_double, 8.0_c_double, 9.0_c_double])
        if (point_id /= 0_c_long_long) error stop 31

        ! local_points is finalized automatically on scope exit.
        result_points = local_points
    end subroutine points_scope

    subroutine grid_scope(result_grid)
        type(vtkUnstructuredGrid), intent(inout) :: result_grid
        type(vtkUnstructuredGrid) :: local_grid
        type(vtkPoints) :: local_points
        integer(c_long_long) :: point_id

        call local_points%New()
        point_id = local_points%InsertNextPoint([1.0_c_double, 2.0_c_double, 3.0_c_double])
        if (point_id /= 0_c_long_long) error stop 41

        call local_grid%New()
        call local_grid%SetPoints(local_points)
        result_grid = local_grid

        ! Both locals finalize on scope exit; result_grid must remain valid.
    end subroutine grid_scope

end program test_derived_assignment_lifetime
