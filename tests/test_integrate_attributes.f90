program test_integrate_attributes
    use vtk_precision_m, only: rp, ip, id
    use vtkXMLUnstructuredGridReader_m
    use vtkUnstructuredGrid_m
    use vtkPolyData_m
    use vtkPlane_m
    use vtkCutter_m
    use vtkIntegrateAttributes_m
    use vtkPointData_m
    use vtkCellData_m
    use vtkDataArray_m
    implicit none

    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkUnstructuredGrid) :: grid, result_grid
    type(vtkIntegrateAttributes) :: integral
    type(vtkPlane) :: plane
    type(vtkCutter) :: cutter
    type(vtkPolyData) :: surface
    logical :: ok
    character(4096) :: path

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read two-cell volume'
    call reader%GetOutput(grid)

    ! The box is [0,2] x [0,1] x [0,1]. Its mean temperature is 3.5.
    call integral%New()
    call integral%SetInputData(grid)
    call integral%Update()
    call integral%GetOutput(result_grid)
    call check_result('Volume', 2._rp, 7._rp)
    call result_grid%Delete()

    ! At x=0.5 the section has unit area and mean temperature 3.
    call plane%New()
    call plane%SetOrigin([0.5_rp, 0._rp, 0._rp])
    call plane%SetNormal([1._rp, 0._rp, 0._rp])
    call cutter%New()
    call cutter%SetCutFunction(plane)
    call cutter%SetInputData(grid)
    call cutter%SetValue(0_ip, 0._rp)
    call cutter%Update()
    call cutter%GetOutput(surface)
    call integral%SetInputData(surface)
    call integral%Update()
    call integral%GetOutput(result_grid)
    call integral%Delete()
    call check_result('Area', 1._rp, 3._rp)

    call result_grid%Delete()
    call surface%Delete()
    call cutter%Delete()
    call plane%Delete()
    call grid%Delete()
    call reader%Delete()
    print '(a)', 'INTEGRAL01_PASS volume=2 volume_integral=7 area=1 area_integral=3'

contains
    subroutine check_result(name, expected_measure, expected_integral)
        character(*), intent(in) :: name
        real(rp), intent(in) :: expected_measure, expected_integral
        type(vtkPointData) :: points
        type(vtkCellData) :: cells
        type(vtkDataArray) :: field, measure

        call result_grid%GetPointData(points)
        call result_grid%GetCellData(cells)
        call points%GetArray('Temperature', field)
        call cells%GetArray(name, measure)
        if (measure%GetNumberOfTuples() /= 1 .or. field%GetNumberOfTuples() /= 1) error stop 'Missing integral'
        if (.not. (abs(measure%GetComponent(0_id,0_ip)-expected_measure) < 1.e-6_rp)) error stop 'Wrong measure'
        if (.not. (abs(field%GetComponent(0_id,0_ip)-expected_integral) < 1.e-6_rp)) error stop 'Wrong integral'
        call measure%Delete()
        call field%Delete()
        call cells%Delete()
        call points%Delete()
    end subroutine
end program
