program test_threshold_selection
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

    call check('selected0', FIELD_ASSOCIATION_CELLS, 'vectors', VTK_COMPONENT_MODE_USE_SELECTED, &
        0_ip, .true., .false., .false., [10._rp,20._rp])
    call check('selected1', FIELD_ASSOCIATION_CELLS, 'vectors', VTK_COMPONENT_MODE_USE_SELECTED, &
        1_ip, .true., .false., .false., [20._rp,30._rp])
    call check('all components', FIELD_ASSOCIATION_CELLS, 'vectors', VTK_COMPONENT_MODE_USE_ALL, &
        0_ip, .true., .false., .false., [20._rp])
    call check('any component', FIELD_ASSOCIATION_CELLS, 'vectors', VTK_COMPONENT_MODE_USE_ANY, &
        0_ip, .true., .false., .false., values)
    call check('all points', FIELD_ASSOCIATION_POINTS, 'point_scalar', VTK_COMPONENT_MODE_USE_SELECTED, &
        0_ip, .true., .false., .false., [20._rp])
    call check('any point', FIELD_ASSOCIATION_POINTS, 'point_scalar', VTK_COMPONENT_MODE_USE_SELECTED, &
        0_ip, .false., .false., .false., [20._rp,30._rp])
    call check('continuous range', FIELD_ASSOCIATION_POINTS, 'point_scalar', VTK_COMPONENT_MODE_USE_SELECTED, &
        0_ip, .false., .true., .false., values)
    call check('invert all points', FIELD_ASSOCIATION_POINTS, 'point_scalar', VTK_COMPONENT_MODE_USE_SELECTED, &
        0_ip, .true., .false., .true., [10._rp,30._rp])
    call vectors%Delete()
    call pd%Delete()
    call cd%Delete()
    call point_values%Delete()
    call cell_values%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'TH05A_SELECTION_PASS'
contains
    subroutine check(label, association, name, mode, component, all_scalars, continuous, invert, expected)
        character(*), intent(in) :: label, name
        integer(ip), intent(in) :: association, mode, component
        logical, intent(in) :: all_scalars, continuous, invert
        real(rp), intent(in) :: expected(:)
        type(vtkThreshold) :: filter
        type(vtkUnstructuredGrid) :: output
        type(vtkCellData) :: data
        type(vtkDoubleArray) :: array
        real(rp) :: value
        logical :: ok
        integer :: n

        call filter%New()
        call filter%SetInputData(grid)
        call filter%SetInputArrayToProcess(0, 0, 0, association, name)
        call filter%SetLowerThreshold(19._rp)
        call filter%SetUpperThreshold(21._rp)
        call filter%SetThresholdFunction(THRESHOLD_BETWEEN)
        call filter%SetComponentMode(mode)
        call filter%SetSelectedComponent(component)
        call filter%SetAllScalars(all_scalars)
        call filter%SetUseContinuousCellRange(continuous)
        call filter%SetInvert(invert)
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
        print *, 'TH05A_CASE_PASS ', label
    end subroutine
end program
