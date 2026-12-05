program test_clip_table_basic
    use vtkTableBasedClipDataSet_m, only: vtkTableBasedClipDataSet
    use vtkPlane_m, only: vtkPlane
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtk_precision_m, only: rp, id
    implicit none

    type(vtkTableBasedClipDataSet) :: clip
    type(vtkPlane) :: plane
    type(vtkUnstructuredGrid) :: grid, output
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

    do side = 1, -1, -2
        call clip%SetInsideOut(side == -1)
        if (clip%GetInsideOut() .neqv. (side == -1)) error stop 'InsideOut'
        call clip%Update()
        call clip%GetOutput(output)
        if (output%GetNumberOfCells() < 2_id) error stop 'missing cells'
        call output%GetPoints(result_points)
        boundary = .false.
        do i = 0_id, output%GetNumberOfPoints()-1_id
            call result_points%GetPoint(i,x,ok)
            if (.not. ok) error stop 'GetPoint'
            if (side*x(1) < -1.e-6_rp) error stop 'wrong half-space'
            if (abs(x(1)) < 1.e-6_rp) boundary = .true.
        end do
        if (.not. boundary) error stop 'missing intersection'
        call result_points%Delete()
    end do
    call clip%Delete()
    if (output%GetNumberOfCells() < 2_id) error stop 'output lifetime'
    call output%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'CLIP_TABLE_BASIC_PASS'
end program
