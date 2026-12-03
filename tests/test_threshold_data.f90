program test_threshold_data
    use vtk_precision_m, only: rp, ip, id
    use vtkThreshold_m
    use vtkDataObject_m, only: FIELD_ASSOCIATION_POINTS, FIELD_ASSOCIATION_CELLS
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    implicit none
    type(vtkUnstructuredGrid) :: grid
    type(vtkPoints) :: points
    type(vtkDoubleArray) :: cell_values, point_values
    type(vtkCellData) :: cd
    type(vtkPointData) :: pd
    real(rp), parameter :: values(3) = [10._rp, 20._rp, 30._rp]
    integer :: i
    integer(id) :: j, k

    call grid%New()
    call points%New()
    call cell_values%New()
    call point_values%New()
    call cell_values%SetName('cell_scalar')
    call point_values%SetName('point_scalar')
    call cell_values%SetNumberOfComponents(1)
    call point_values%SetNumberOfComponents(1)

    ! Three disjoint triangles; each has a constant point scalar.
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
        do k = 0_id, 2_id
            if (point_values%InsertNextTuple([values(i)]) /= j+k) error stop 'point scalar'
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

    call check(FIELD_ASSOCIATION_CELLS, 'cell_scalar', THRESHOLD_BETWEEN, 20._rp, 30._rp, values(2:3))
    call check(FIELD_ASSOCIATION_CELLS, 'cell_scalar', THRESHOLD_LOWER, 20._rp, 30._rp, values(1:2))
    call check(FIELD_ASSOCIATION_CELLS, 'cell_scalar', THRESHOLD_UPPER, 10._rp, 20._rp, values(2:3))
    call check(FIELD_ASSOCIATION_POINTS, 'point_scalar', THRESHOLD_BETWEEN, 20._rp, 20._rp, values(2:2))
    call check(FIELD_ASSOCIATION_CELLS, 'cell_scalar', THRESHOLD_BETWEEN, 40._rp, 50._rp, values(1:0))

    call pd%Delete()
    call cd%Delete()
    call point_values%Delete()
    call cell_values%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'TH03_DATA_PASS'
contains
    subroutine check(association, name, mode, lower, upper, expected)
        integer, intent(in) :: association
        character(*), intent(in) :: name
        integer(ip), intent(in) :: mode
        real(rp), intent(in) :: lower, upper, expected(:)
        type(vtkThreshold) :: filter
        type(vtkUnstructuredGrid) :: output
        type(vtkCellData) :: data
        type(vtkDoubleArray) :: array
        real(rp) :: value
        logical :: ok
        integer :: n

        call filter%New()
        call filter%SetInputData(grid)
        call filter%SetInputArrayToProcess(0,0,0,association,name)
        call filter%SetLowerThreshold(lower)
        call filter%SetUpperThreshold(upper)
        call filter%SetThresholdFunction(mode)
        call filter%Update()
        call filter%GetOutput(output)
        call filter%Delete()
        if (output%GetNumberOfCells() /= size(expected)) error stop 'cell count'
        if (output%GetNumberOfPoints() /= 3*size(expected)) error stop 'point count'
        if (size(expected) > 0) then
            call output%GetCellData(data)
            call data%GetArray('cell_scalar',array)
            if (array%GetNumberOfTuples() /= size(expected)) error stop 'tuple count'
            do n = 1, size(expected)
                call array%GetValue(int(n-1,id),value,ok)
                if (.not. ok) error stop 'scalar read'
                if (value /= expected(n)) error stop 'scalar mismatch'
            end do
            call array%Delete()
            call data%Delete()
        end if
        call output%Delete()
        print *, 'TH03_CASE_PASS ', name, mode, lower, upper
    end subroutine
end program
