program test_clip_dataset_scalars
    use vtk_precision_m, only: rp, id
    use vtkClipDataSet_m, only: vtkClipDataSet
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkDataObject_m, only: FIELD_ASSOCIATION_POINTS
    implicit none

    type(vtkClipDataSet) :: clip, reverse_clip
    type(vtkUnstructuredGrid) :: grid, output, other, complement
    type(vtkPoints) :: points
    type(vtkDoubleArray) :: scalars, cells
    type(vtkPointData) :: pd
    type(vtkCellData) :: cd
    integer(id) :: k
    logical :: ok

    call grid%New()
    call points%New()
    call scalars%New()
    call cells%New()
    call scalars%SetName('Temperature')
    call cells%SetName('Material')
    call scalars%SetNumberOfComponents(1)
    call cells%SetNumberOfComponents(1)

    k = points%InsertNextPoint([-1._rp, 0._rp, 0._rp])
    k = points%InsertNextPoint([1._rp, 0._rp, 0._rp])
    k = points%InsertNextPoint([1._rp, 1._rp, 0._rp])
    k = scalars%InsertNextTuple([10._rp])
    k = scalars%InsertNextTuple([30._rp])
    k = scalars%InsertNextTuple([30._rp])
    k = cells%InsertNextTuple([42._rp])
    call grid%SetPoints(points)
    k = grid%ForVtkInsertNextTriangle(0_id, 1_id, 2_id)
    if (k < 0_id) error stop 'triangle'
    call grid%GetPointData(pd)
    call grid%GetCellData(cd)
    call pd%SetScalars(scalars, ok)
    if (.not. ok) error stop 'active scalars'
    if (cd%AddArray(cells) < 0) error stop 'cell array'

    call clip%New()
    call clip%SetInputData(grid)
    call clip%SetInputArrayToProcess(0, 0, 0, FIELD_ASSOCIATION_POINTS, 'Temperature')
    call clip%SetValue(20._rp)
    call clip%GenerateClipScalarsOff()
    call clip%GenerateClippedOutputOn()
    call clip%InsideOutOff()
    call clip%Update()
    call clip%GetOutput(output)
    call clip%GetClippedOutput(complement)
    call check_complement(complement)
    call clip%Delete()
    call check(output, 1._rp)
    call reverse_clip%New()
    call reverse_clip%SetInputData(grid)
    call reverse_clip%SetInputArrayToProcess(0, 0, 0, FIELD_ASSOCIATION_POINTS, 'Temperature')
    call reverse_clip%SetValue(20._rp)
    call reverse_clip%GenerateClipScalarsOff()
    call reverse_clip%GenerateClippedOutputOff()
    call reverse_clip%InsideOutOn()
    call reverse_clip%Update()
    call reverse_clip%GetOutput(other)
    call reverse_clip%Delete()
    call check(other, -1._rp)
    print *, 'CLIP_DATASET_SCALARS_PASS'

contains

    subroutine check_complement(data)
        type(vtkUnstructuredGrid), intent(inout) :: data
        type(vtkPointData) :: point_data
        type(vtkCellData) :: cell_data
        type(vtkDoubleArray) :: material
        integer(id) :: i
        real(rp) :: v
        logical :: valid

        if (data%GetNumberOfCells() < 1_id) error stop 'empty complement'
        call data%GetPointData(point_data)
        call data%GetCellData(cell_data)
        call cell_data%GetArray('Material', material)
        if (material%GetNumberOfTuples() /= data%GetNumberOfCells()) error stop 'complement cell tuples'
        do i = 0_id, data%GetNumberOfCells()-1_id
            call material%GetValue(i, v, valid)
            if (.not. valid .or. abs(v-42._rp) > 1.e-6_rp) error stop 'complement material'
        end do
        print *, 'NATIVE_COMPLEMENT_POINT_ARRAY_COUNT=', point_data%GetNumberOfArrays()
        ! VTK 9.6.20260607 native probe reports zero arrays for this fixture.
        ! Do not require missing arrays in future VTK versions.
    end subroutine check_complement

    subroutine check(data, side)
        type(vtkUnstructuredGrid), intent(inout) :: data
        real(rp), intent(in) :: side
        type(vtkPoints) :: pts
        type(vtkPointData) :: point_data
        type(vtkCellData) :: cell_data
        type(vtkDoubleArray) :: values, material
        integer(id) :: i, j
        integer(id), allocatable :: ids(:)
        integer :: status
        real(rp) :: xyz(3), v
        logical :: valid, boundary
        real(rp), parameter :: tol = 1.e-6_rp

        if (data%GetNumberOfCells() < 1_id) error stop 'empty output'
        call data%GetPoints(pts)
        call data%GetPointData(point_data)
        call data%GetCellData(cell_data)
        call point_data%GetArray('Temperature', values)
        call cell_data%GetArray('Material', material)
        if (values%GetNumberOfTuples() /= data%GetNumberOfPoints()) error stop 'point tuples'
        if (material%GetNumberOfTuples() /= data%GetNumberOfCells()) error stop 'cell tuples'
        boundary = .false.
        do i = 0_id, data%GetNumberOfPoints()-1_id
            call pts%GetPoint(i, xyz, valid)
            if (.not. valid) error stop 'point read'
            call values%GetValue(i, v, valid)
            if (.not. valid) error stop 'scalar read'
            if (abs(v - (20._rp + 10._rp*xyz(1))) > tol) error stop 'interpolation'
            ! Some filters share points between the two output datasets.
            if (abs(xyz(1)) < tol) boundary = .true.
        end do
        if (.not. boundary) error stop 'missing intersection'
        do i = 0_id, data%GetNumberOfCells()-1_id
            call data%GetCellPointIds(i, ids, status)
            if (status /= 0) error stop 'connectivity'
            do j = 1, size(ids)
                call pts%GetPoint(ids(j), xyz, valid)
                if (.not. valid .or. side*xyz(1) < -tol) error stop 'wrong side'
            end do
            call material%GetValue(i, v, valid)
            if (.not. valid .or. abs(v-42._rp) > tol) error stop 'cell value'
        end do
    end subroutine check
end program test_clip_dataset_scalars
