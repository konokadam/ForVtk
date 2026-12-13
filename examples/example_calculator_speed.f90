program example_calculator_speed
    use vtk_precision_m, only: rp, ip, id
    use vtkXMLPolyDataReader_m
    use vtkPolyData_m
    use vtkArrayCalculator_m
    use vtkCellData_m
    use vtkDataArray_m
    use vtkIntegrateAttributes_m
    use vtkUnstructuredGrid_m
    implicit none

    type(vtkXMLPolyDataReader) :: reader
    type(vtkPolyData) :: surface, derived
    type(vtkArrayCalculator) :: calc
    type(vtkCellData) :: cells
    type(vtkDataArray) :: field
    type(vtkIntegrateAttributes) :: integral
    type(vtkUnstructuredGrid) :: total
    real(rp), allocatable :: speed(:)
    real(rp) :: integrated_speed, expected(2)
    integer(id) :: i, count
    character(4096) :: path, option
    logical :: ok

    call get_command_argument(1, path)
    call get_command_argument(2, option)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read input surface'
    call reader%GetOutput(surface)

    ! Compute one scalar per cell from the three-component Velocity field.
    call calc%New()
    call calc%SetInputData(surface)
    call calc%SetAttributeTypeToCellData()
    call calc%AddVectorArrayName('Velocity')
    call calc%SetFunction('mag(Velocity)')
    call calc%SetResultArrayName('Speed')
    call calc%Update()
    call calc%GetOutput(derived)
    call calc%Delete()

    call derived%GetCellData(cells)
    call cells%GetArray('Speed',field)
    count = derived%GetNumberOfCells()
    if (count <= 0 .or. field%GetNumberOfTuples() /= count) error stop 'Missing cell speeds'
    if (field%GetNumberOfComponents() /= 1) error stop 'Expected a scalar result'
    allocate(speed(count))
    do i = 1_id, count
        speed(i) = field%GetComponent(i-1_id,0_ip)
    end do
    call field%Delete()
    call cells%Delete()

    ! Integral of speed over the surface, including tangential velocity.
    call integral%New()
    call integral%SetInputData(derived)
    call integral%Update()
    call integral%GetOutput(total)
    call total%GetCellData(cells)
    call cells%GetArray('Speed',field)
    if (field%GetNumberOfTuples() /= 1_id) error stop 'Missing surface integral'
    integrated_speed = field%GetComponent(0_id,0_ip)
    print *, 'Speed range:', minval(speed), maxval(speed)
    print *, 'Surface integral of speed:', integrated_speed
    if (trim(option) == '--check') then
        expected = sqrt([21._rp,13._rp])
        if (count /= 2_id) error stop 'Expected two patches'
        if (.not. all(abs(speed-expected)<1.e-6_rp)) error stop 'Incorrect speeds'
        if (.not. (abs(integrated_speed-dot_product(expected,[0.5_rp,1.5_rp]))<1.e-6_rp)) &
            error stop 'Incorrect surface integral'
        print '(a)', 'CALC01_PASS cells=2 components=1'
    end if
    call field%Delete()
    call cells%Delete()
    call total%Delete()
    call integral%Delete()
    call derived%Delete()
    call surface%Delete()
    call reader%Delete()
end program
