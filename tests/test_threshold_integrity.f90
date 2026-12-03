program test_threshold_integrity
    use vtk_precision_m, only: rp, ip, id
    use vtkThreshold_m
    use vtkDataObject_m, only: FIELD_ASSOCIATION_POINTS, FIELD_ASSOCIATION_CELLS
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkType_m, only: VTK_FLOAT, VTK_DOUBLE
    implicit none
    type(vtkUnstructuredGrid) :: grid
    type(vtkPoints) :: points
    type(vtkDoubleArray) :: cell_values, point_values, vectors
    type(vtkCellData) :: cd
    type(vtkPointData) :: pd
    real(rp), parameter :: values(3) = [10._rp, 20._rp, 30._rp]
    integer :: i, npoint
    integer(id) :: j, k

    real(rp), parameter :: vec(2,3) = reshape([20._rp, 10._rp, 20._rp, 20._rp, 10._rp, 20._rp], [2,3])
    real(rp), parameter :: scalars(3,3) = reshape([10._rp, 30._rp, 30._rp, &
        20._rp, 20._rp, 20._rp, 10._rp, 20._rp, 10._rp], [3,3])

    call grid%New()
    call points%New()
    call cell_values%New()
    call point_values%New()
    call vectors%New()
    call vectors%SetName("vectors")
    call vectors%SetNumberOfComponents(2)
    call cell_values%SetName('cell_scalar')
    call point_values%SetName('point_scalar')
    call cell_values%SetNumberOfComponents(1)
    call point_values%SetNumberOfComponents(1)

    ! Three disjoint triangles with varying point scalars.
    do i = 1, 3
        j = int(3*(i-1), id)
        k = points%InsertNextPoint([real(2*i,rp), 0._rp, 0._rp])
        if (k /= j) error stop 'point 0'
        k = points%InsertNextPoint([real(2*i+1,rp), 0._rp, 0._rp])
        if (k /= j+1_id) error stop 'point 1'
        k = points%InsertNextPoint([real(2*i,rp), 1._rp, 0._rp])
        if (k /= j+2_id) error stop 'point 2'
        k = cell_values%InsertNextTuple([values(i)])
        if (k /= int(i-1,id)) error stop 'cell scalar'
        if (vectors%InsertNextTuple(vec(:,i)) /= int(i-1,id)) error stop 'vector tuple'
        do npoint = 1, 3
            if (point_values%InsertNextTuple([scalars(npoint,i)]) /= j+int(npoint-1,id)) error stop 'point scalar'
        end do
    end do
    call grid%SetPoints(points)
    do i = 1, 3
        j = int(3*(i-1),id)
        k = grid%ForVtkInsertNextTriangle(j,j+1_id,j+2_id)
        if (k /= int(i-1,id)) error stop 'triangle'
    end do
    call grid%GetCellData(cd)
    call grid%GetPointData(pd)
    if (cd%AddArray(cell_values) < 0) error stop 'cell array'
    if (pd%AddArray(point_values) < 0) error stop 'point array'
    if (cd%AddArray(vectors) < 0) error stop 'vector array'

    call check(0_ip, VTK_FLOAT)
    call check(1_ip, VTK_DOUBLE)
    call check(2_ip, VTK_DOUBLE)
    call vectors%Delete()
    call pd%Delete()
    call cd%Delete()
    call point_values%Delete()
    call cell_values%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'TH05B_INTEGRITY_PASS'
contains
    subroutine check(precision, expected_type)
        integer(ip), intent(in) :: precision, expected_type
        type(vtkThreshold) :: filter
        type(vtkUnstructuredGrid) :: output
        type(vtkPoints) :: out_points
        type(vtkPointData) :: out_pd
        type(vtkCellData) :: out_cd
        type(vtkDoubleArray) :: arr, vec_arr, cell_arr
        integer(id), allocatable :: ids(:)
        integer(ip) :: status
        integer :: c, j, source, m
        integer(id) :: point_id
        real(rp) :: xyz(3), expected_xyz(3), scalar, tuple(2)
        logical :: ok, seen(6)
        character(:), allocatable :: mode0, mode1, mode2

        call filter%New()
        call filter%SetComponentModeToUseSelected()
        mode0 = filter%GetComponentModeAsString()
        call filter%SetComponentModeToUseAll()
        mode1 = filter%GetComponentModeAsString()
        call filter%SetComponentModeToUseAny()
        mode2 = filter%GetComponentModeAsString()
        if (min(len_trim(mode0),len_trim(mode1),len_trim(mode2)) == 0) error stop 'mode string empty'
        if (mode0 == mode1 .or. mode0 == mode2 .or. mode1 == mode2) error stop 'mode strings not distinct'
        print *, 'TH05B_MODE_STRINGS ', mode0, ' / ', mode1, ' / ', mode2
        call filter%SetComponentModeToUseSelected()
        call filter%SetInputData(grid)
        call filter%SetInputArrayToProcess(0,0,0,FIELD_ASSOCIATION_CELLS,'cell_scalar')
        call filter%SetLowerThreshold(20._rp)
        call filter%SetUpperThreshold(30._rp)
        call filter%SetThresholdFunction(THRESHOLD_BETWEEN)
        call filter%SetOutputPointsPrecision(precision)
        call filter%Update()
        call filter%GetOutput(output)
        call filter%Delete()
        if (output%GetNumberOfCells() /= 2) error stop 'cell count'
        if (output%GetNumberOfPoints() /= 6) error stop 'point count'
        call output%GetPoints(out_points)
        if (out_points%GetDataType() /= expected_type) error stop 'coordinate storage type'
        call output%GetPointData(out_pd)
        call output%GetCellData(out_cd)
        call out_pd%GetArray('point_scalar',arr)
        call out_cd%GetArray('vectors',vec_arr)
        call out_cd%GetArray('cell_scalar',cell_arr)
        if (arr%GetNumberOfTuples() /= 6 .or. arr%GetNumberOfComponents() /= 1) error stop 'point shape'
        if (vec_arr%GetNumberOfTuples() /= 2 .or. vec_arr%GetNumberOfComponents() /= 2) error stop 'vector shape'
        if (cell_arr%GetNumberOfTuples() /= 2 .or. cell_arr%GetNumberOfComponents() /= 1) error stop 'cell shape'
        seen = .false.
        do c = 1, 2
            source = c+1
            if (output%GetCellType(int(c-1,id)) /= 5) error stop 'triangle type'
            call output%GetCellPointIds(int(c-1,id),ids,status)
            if (status /= 0 .or. size(ids) /= 3) error stop 'connectivity'
            call cell_arr%GetValue(int(c-1,id),scalar,ok)
            if (.not. ok .or. scalar /= values(source)) error stop 'cell scalar'
            call vec_arr%GetTuple(int(c-1,id),tuple,ok)
            if (.not. ok .or. any(tuple /= vec(:,source))) error stop 'vector tuple'
            do j = 1, 3
                point_id = ids(j)
                if (point_id < 0 .or. point_id >= 6) error stop 'point id range'
                m = int(point_id)+1
                if (seen(m)) error stop 'unexpected shared point'
                seen(m) = .true.
                call points%GetPoint(int(3*(source-1)+j-1,id),expected_xyz,ok)
                if (.not. ok) error stop 'input coordinate'
                call out_points%GetPoint(point_id,xyz,ok)
                if (.not. ok .or. any(xyz /= expected_xyz)) error stop 'coordinate mismatch'
                call arr%GetValue(point_id,scalar,ok)
                if (.not. ok .or. scalar /= scalars(j,source)) error stop 'point scalar'
            end do
        end do
        if (.not. all(seen)) error stop 'missing point'
        call cell_arr%Delete()
        call vec_arr%Delete()
        call arr%Delete()
        call out_cd%Delete()
        call out_pd%Delete()
        call out_points%Delete()
        call output%Delete()
        print *, 'TH05B_CASE_PASS precision=',precision,' type=',expected_type
    end subroutine
end program
