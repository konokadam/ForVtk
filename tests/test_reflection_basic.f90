program test_reflection_basic
    use vtkReflectionFilter_m
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtk_precision_m, only: rp, id
    implicit none
    type(vtkReflectionFilter) :: filter
    type(vtkUnstructuredGrid) :: grid, output
    type(vtkPoints) :: points, reflected
    integer(id) :: k, i
    real(rp) :: xyz(3)
    logical :: ok

    call grid%New()
    call points%New()
    k = points%InsertNextPoint([1._rp, 0._rp, 0._rp])
    k = points%InsertNextPoint([2._rp, 0._rp, 0._rp])
    k = points%InsertNextPoint([1._rp, 1._rp, 0._rp])
    call grid%SetPoints(points)
    k = grid%ForVtkInsertNextTriangle(0_id, 1_id, 2_id)
    if (k /= 0_id) error stop 'triangle'

    call filter%New()
    call filter%SetInputData(grid)
    call filter%SetPlaneToX()
    if (filter%GetPlane() /= USE_X) error stop 'plane'
    call filter%SetCenter(0._rp)
    if (filter%GetCenter() /= 0._rp) error stop 'center'
    call filter%CopyInputOff()
    if (filter%GetCopyInput()) error stop 'copy input'
    call filter%FlipAllInputArraysOn()
    if (.not. filter%GetFlipAllInputArrays()) error stop 'flip arrays'
    call filter%Update()
    call filter%GetOutput(output)
    call filter%Delete()
    if (output%GetNumberOfCells() /= 1_id) error stop 'cell count'
    if (output%GetNumberOfPoints() /= 3_id) error stop 'point count'
    call output%GetPoints(reflected)
    do i = 0_id, 2_id
        call reflected%GetPoint(i, xyz, ok)
        if (.not. ok) error stop 'point read'
        if (xyz(1) /= -1._rp .and. xyz(1) /= -2._rp) error stop 'reflection'
    end do
    call reflected%Delete()
    call output%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'REF02_BASIC_PASS'
end program
