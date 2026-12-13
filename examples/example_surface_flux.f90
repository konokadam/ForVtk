program example_surface_flux
    use vtk_precision_m, only: rp, ip, id
    use vtkXMLPolyDataReader_m
    use vtkPolyData_m
    use vtkIntegrateAttributes_m
    use vtkUnstructuredGrid_m
    use vtkCellData_m
    use vtkDataArray_m
    implicit none

    type(vtkXMLPolyDataReader) :: reader
    type(vtkPolyData) :: surface
    type(vtkIntegrateAttributes) :: filter
    type(vtkUnstructuredGrid) :: result_grid
    type(vtkCellData) :: fields
    type(vtkDataArray) :: measures, pressures, velocities
    real(rp) :: area, mean_pressure, integrated_velocity(3), flux
    real(rp) :: normal(3)
    integer(ip) :: component
    logical :: ok
    character(4096) :: path

    ! This example uses a planar XY section. The chosen positive normal is +Z.
    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read the section'
    call reader%GetOutput(surface)
    call filter%New()
    call filter%SetInputData(surface)
    call filter%Update()
    call filter%GetOutput(result_grid)

    call result_grid%GetCellData(fields)
    call fields%GetArray('Area', measures)
    call fields%GetArray('Pressure', pressures)
    call fields%GetArray('Velocity', velocities)
    call check_array(measures, 1_ip)
    call check_array(pressures, 1_ip)
    call check_array(velocities, 3_ip)

    area = measures%GetComponent(0_id, 0_ip)
    if (.not. (area > 0._rp)) error stop 'Expected a positive section area'
    mean_pressure = pressures%GetComponent(0_id, 0_ip) / area
    do component = 0, 2
        integrated_velocity(component+1) = velocities%GetComponent(0_id, component)
    end do

    ! For a plane its constant unit normal can be applied after integration.
    normal = [0._rp, 0._rp, 1._rp]
    flux = dot_product(integrated_velocity, normal)
    print '(a,f12.6)', 'Area = ', area
    print '(a,f12.6)', 'Area-weighted pressure = ', mean_pressure
    print '(a,f12.6)', 'Flux (+Z) = ', flux
    print '(a,f12.6)', 'Flux (-Z) = ', dot_product(integrated_velocity, -normal)

    call velocities%Delete()
    call pressures%Delete()
    call measures%Delete()
    call fields%Delete()
    call result_grid%Delete()
    call filter%Delete()
    call surface%Delete()
    call reader%Delete()
contains
    subroutine check_array(array, components)
        type(vtkDataArray), intent(in) :: array
        integer(ip), intent(in) :: components
        if (array%GetNumberOfTuples() /= 1 .or. array%GetNumberOfComponents() /= components) &
            error stop 'Missing or unexpected integrated cell array'
    end subroutine
end program
