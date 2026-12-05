program test_clip_table_outputs
    use vtkTableBasedClipDataSet_m, only: vtkTableBasedClipDataSet
    use vtkPlane_m, only: vtkPlane
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtk_precision_m, only: rp, id
    implicit none

    type(vtkTableBasedClipDataSet) :: clip
    type(vtkPlane) :: plane
    type(vtkUnstructuredGrid) :: grid, output, other
    type(vtkPoints) :: points, result_points
    integer(id) :: k, i, base
    integer :: j, side
    real(rp) :: x(3), offset
    logical :: ok, boundary

    call grid%New()
    call points%New()

    ! Three triangles: negative, crossing, positive half-space.
    do j = -1, 1
        offset = 3.0_rp * j
        base = points%GetNumberOfPoints()
        k = points%InsertNextPoint([offset-1.0_rp,0.0_rp,0.0_rp])
        k = points%InsertNextPoint([offset+1.0_rp,0.0_rp,0.0_rp])
        k = points%InsertNextPoint([offset+1.0_rp,1.0_rp,0.0_rp])
    end do
    call grid%SetPoints(points)
    do j = 0, 2
        base = int(3*j,id)
        k = grid%ForVtkInsertNextTriangle(base,base+1_id,base+2_id)
        if (k < 0_id) error stop 'insert triangle'
    end do

    call plane%New()
    call plane%SetOrigin([0.0_rp,0.0_rp,0.0_rp])
    call plane%SetNormal([1.0_rp,0.0_rp,0.0_rp])
    call clip%New()
    call clip%SetInputData(grid)
    call clip%SetClipFunction(plane)
    call plane%Delete() ! Native filter retains the implicit function.
    call clip%SetValue(0.0_rp)
    if (clip%GetValue() /= 0.0_rp) error stop 'value'

    call clip%GenerateClipScalarsOn()
    if (.not. clip%GetGenerateClipScalars()) error stop 'scalars on'
    call clip%GenerateClipScalarsOff()
    if (clip%GetGenerateClipScalars()) error stop 'scalars off'
    call clip%GenerateClippedOutputOff()
    if (clip%GetGenerateClippedOutput()) error stop 'other off'
    call clip%GenerateClippedOutputOn()
    if (.not. clip%GetGenerateClippedOutput()) error stop 'other on'
    call clip%InsideOutOff()
    call clip%Update()
    call clip%GetOutput(output)
    call clip%GetClippedOutput(other)
    if (output%GetNumberOfCells() < 2_id) error stop 'primary cells'
    if (other%GetNumberOfCells() < 2_id) error stop 'secondary cells'
    call clip%Delete()
    if (output%GetNumberOfCells() < 2_id) error stop 'primary lifetime'
    if (other%GetNumberOfCells() < 2_id) error stop 'secondary lifetime'
    call other%Delete()
    call output%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'CLIP_TABLE_OUTPUTS_PASS'
end program
