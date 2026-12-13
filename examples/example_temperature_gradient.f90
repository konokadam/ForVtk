program example_temperature_gradient
    use vtk_precision_m, only: rp, ip, id
    use vtkDataObject_m, only: FIELD_ASSOCIATION_POINTS
    use vtkXMLUnstructuredGridReader_m
    use vtkUnstructuredGrid_m
    use vtkGradientFilter_m
    use vtkPointData_m
    use vtkDataArray_m
    implicit none

    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkUnstructuredGrid) :: grid, derived
    type(vtkGradientFilter) :: filter
    type(vtkPointData) :: fields
    type(vtkDataArray) :: result_array
    real(rp), allocatable :: gradient(:,:)
    integer(id) :: n, point
    integer(ip) :: component
    character(4096) :: input, mode
    logical :: ok

    call get_command_argument(1, input)
    call get_command_argument(2, mode)
    call reader%New()
    call reader%SetFileName(trim(input))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read VTU'
    call reader%GetOutput(grid)

    call filter%New()
    call filter%SetInputData(grid)
    call filter%SetInputScalars(FIELD_ASSOCIATION_POINTS, 'Temperature')
    call filter%SetResultArrayName('TemperatureGradient')
    call filter%Update()
    call filter%GetOutput(derived)
    call filter%Delete()

    call derived%GetPointData(fields)
    call fields%GetArray('TemperatureGradient', result_array)
    n = derived%GetNumberOfPoints()
    if (n <= 0 .or. result_array%GetNumberOfTuples() /= n) error stop 'Missing point gradients'
    if (result_array%GetNumberOfComponents() /= 3) error stop 'Expected three spatial derivatives'
    allocate(gradient(3,n))
    do point = 1_id, n
        do component = 1, 3
            gradient(component,point) = result_array%GetComponent(point-1_id, component-1_ip)
        end do
    end do
    call result_array%Delete()
    call fields%Delete()
    call derived%Delete()
    call grid%Delete()
    call reader%Delete()

    print *, 'First point gradient (dT/dx, dT/dy, dT/dz):', gradient(:,1)
    if (trim(mode) == '--check') then
        if (n /= 12_id) error stop 'Expected 12 mesh points'
        do component = 1, 3
            if (.not. all(abs(gradient(component,:)-real(component,rp)) < 1.e-6_rp)) &
                error stop 'Incorrect gradient component'
        end do
        print '(a)', 'GRAD01_PASS points=12 gradient=(1,2,3)'
    end if
end program
