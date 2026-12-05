program test_derived_assignment_lifetime
    use vtk_precision_m, only: rp, id
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none

    type(vtkPoints) :: survivor
    type(vtkUnstructuredGrid) :: grid_survivor
    real(rp) :: xyz(3)
    logical :: ok

    call points_scope(survivor)
    if (survivor%GetNumberOfPoints() /= 1_id) error stop 21
    call survivor%GetPoint(0_id, xyz, ok)
    if (.not. ok) error stop 22
    if (any(abs(xyz - [7.0_rp, 8.0_rp, 9.0_rp]) > 1.0e-12_rp)) error stop 23

    call grid_scope(grid_survivor)
    if (grid_survivor%GetNumberOfPoints() /= 1_id) error stop 24

    call survivor%Delete()
    call grid_survivor%Delete()
    print '(A)', 'DERIVED_ASSIGNMENT_LIFETIME_PASS'

contains

    subroutine points_scope(result_points)
        type(vtkPoints), intent(inout) :: result_points
        type(vtkPoints) :: local_points
        integer(id) :: point_id

        call local_points%New()
        point_id = local_points%InsertNextPoint([7.0_rp, 8.0_rp, 9.0_rp])
        if (point_id /= 0_id) error stop 31

        ! local_points is finalized automatically on scope exit.
        result_points = local_points
    end subroutine points_scope

    subroutine grid_scope(result_grid)
        type(vtkUnstructuredGrid), intent(inout) :: result_grid
        type(vtkUnstructuredGrid) :: local_grid
        type(vtkPoints) :: local_points
        integer(id) :: point_id

        call local_points%New()
        point_id = local_points%InsertNextPoint([1.0_rp, 2.0_rp, 3.0_rp])
        if (point_id /= 0_id) error stop 41

        call local_grid%New()
        call local_grid%SetPoints(local_points)
        result_grid = local_grid

        ! Both locals finalize on scope exit; result_grid must remain valid.
    end subroutine grid_scope

end program test_derived_assignment_lifetime
