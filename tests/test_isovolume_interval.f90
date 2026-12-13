program test_isovolume_interval
    use vtk_precision_m, only: rp, ip, id
    use vtkXMLUnstructuredGridReader_m
    use vtkUnstructuredGrid_m
    use vtkTableBasedClipDataSet_m
    use vtkIntegrateAttributes_m
    use vtkThreshold_m, only: vtkThreshold, THRESHOLD_BETWEEN
    use vtkDataObject_m, only: FIELD_ASSOCIATION_CELLS
    use vtkPoints_m
    use vtkPointData_m
    use vtkCellData_m
    use vtkDataArray_m
    implicit none

    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkUnstructuredGrid) :: grid, band
    character(4096) :: path
    logical :: ok

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read isovolume fixture'
    call reader%GetOutput(grid)
    call reader%Delete()

    ! First cut lies inside the left cell, second cut inside the right cell.
    call clip_band(0.75_rp, 1.25_rp)
    call check_band(0.75_rp, 1.25_rp)
    call clip_band(0.5_rp, 1._rp)
    call check_band(0.5_rp, 1._rp)
    call clip_band(-2._rp, -1._rp)
    if (band%GetNumberOfCells() /= 0_id) error stop 'Expected empty isovolume'
    call clip_band(0.75_rp, 0.75_rp)
    if (band%GetNumberOfCells() /= 0_id) error stop 'Expected empty equal interval on this linear field'
    call clip_band(1.25_rp, 0.75_rp)
    if (band%GetNumberOfCells() /= 0_id) error stop 'Expected empty reversed interval'

    ! The same intervals select whole cells using their center values.
    call check_cell_interval(0.75_rp, 1.25_rp, 0_id)
    call check_cell_interval(0.5_rp, 1._rp, 1_id)
    call band%Delete()
    call grid%Delete()
    print '(a)', 'ISO03_PASS crossing_volume=0.5 aligned_volume=0.5 outside_cells=0'
    print '(a)', 'ISO04_PASS crossing_cells=0 aligned_cells=1 aligned_cell_volume=1 equal_cells=0 reversed_cells=0'

contains
    subroutine check_cell_interval(lower, upper, expected_cells)
        real(rp), intent(in) :: lower, upper
        integer(id), intent(in) :: expected_cells
        type(vtkThreshold) :: selection
        type(vtkUnstructuredGrid) :: selected, total
        type(vtkIntegrateAttributes) :: integral
        type(vtkCellData) :: cells
        type(vtkDataArray) :: volume, center

        call selection%New()
        call selection%SetInputData(grid)
        call selection%SetInputArrayToProcess(0_ip, 0_ip, 0_ip, FIELD_ASSOCIATION_CELLS, 'CenterX')
        call selection%SetLowerThreshold(lower)
        call selection%SetUpperThreshold(upper)
        call selection%SetThresholdFunction(THRESHOLD_BETWEEN)
        call selection%Update()
        call selection%GetOutput(selected)
        call selection%Delete()
        if (selected%GetNumberOfCells() /= expected_cells) error stop 'Unexpected selected cell count'

        if (expected_cells == 1_id) then
            call selected%GetCellData(cells)
            call cells%GetArray('CenterX', center)
            if (center%GetNumberOfTuples() /= 1_id) error stop 'Missing cell center'
            if (.not. (abs(center%GetComponent(0_id,0_ip)-0.5_rp) < 1.e-6_rp)) error stop 'Wrong selected cell'
            call center%Delete()
            call cells%Delete()

            call integral%New()
            call integral%SetInputData(selected)
            call integral%Update()
            call integral%GetOutput(total)
            call total%GetCellData(cells)
            call cells%GetArray('Volume', volume)
            if (volume%GetNumberOfTuples() /= 1_id) error stop 'Missing whole-cell volume'
            if (.not. (abs(volume%GetComponent(0_id,0_ip)-1._rp) < 1.e-6_rp)) error stop 'Wrong whole-cell volume'
            call volume%Delete()
            call cells%Delete()
            call total%Delete()
            call integral%Delete()
        end if
        call selected%Delete()
    end subroutine

    subroutine clip_band(lower, upper)
        real(rp), intent(in) :: lower, upper
        type(vtkTableBasedClipDataSet) :: above, below
        type(vtkUnstructuredGrid) :: intermediate

        call above%New()
        call above%SetInputData(grid)
        call above%SetInputArrayToProcess(0_ip,0_ip,0_ip,0_ip,'XCoordinate')
        call above%SetValue(lower)
        call above%InsideOutOff()
        call above%Update()
        call above%GetOutput(intermediate)

        call below%New()
        call below%SetInputData(intermediate)
        call below%SetInputArrayToProcess(0_ip,0_ip,0_ip,0_ip,'XCoordinate')
        call below%SetValue(upper)
        call below%InsideOutOn()
        call below%Update()
        call below%GetOutput(band)
        call below%Delete()
        call intermediate%Delete()
        call above%Delete()
    end subroutine

    subroutine check_band(lower, upper)
        real(rp), intent(in) :: lower, upper
        real(rp), parameter :: tol = 1.e-6_rp
        type(vtkIntegrateAttributes) :: integral
        type(vtkUnstructuredGrid) :: total
        type(vtkPoints) :: points
        type(vtkPointData) :: fields
        type(vtkCellData) :: cells
        type(vtkDataArray) :: temperature, volume
        integer(id) :: i
        real(rp) :: xyz(3), xmin, xmax, expected
        logical :: found

        if (band%GetNumberOfCells() <= 0_id) error stop 'Missing band'
        call band%GetPoints(points)
        call band%GetPointData(fields)
        call fields%GetArray('Temperature', temperature)
        if (temperature%GetNumberOfTuples() /= points%GetNumberOfPoints()) error stop 'Missing temperature'
        xmin = huge(xmin)
        xmax = -huge(xmax)
        do i = 0_id, points%GetNumberOfPoints()-1_id
            call points%GetPoint(i, xyz, found)
            if (.not. found) error stop 'Missing point'
            xmin = min(xmin,xyz(1))
            xmax = max(xmax,xyz(1))
            expected = dot_product(xyz,[1._rp,2._rp,3._rp])
            if (.not. (abs(temperature%GetComponent(i,0_ip)-expected) <= tol)) error stop 'Interpolation failed'
        end do
        if (.not. (abs(xmin-lower)<=tol .and. abs(xmax-upper)<=tol)) error stop 'Wrong band bounds'

        call integral%New()
        call integral%SetInputData(band)
        call integral%Update()
        call integral%GetOutput(total)
        call total%GetCellData(cells)
        call cells%GetArray('Volume', volume)
        if (volume%GetNumberOfTuples() /= 1_id) error stop 'Missing volume'
        if (.not. (abs(volume%GetComponent(0_id,0_ip)-(upper-lower))<=tol)) error stop 'Wrong volume'
        call volume%Delete()
        call cells%Delete()
        call total%Delete()
        call integral%Delete()
        call temperature%Delete()
        call fields%Delete()
        call points%Delete()
    end subroutine
end program
