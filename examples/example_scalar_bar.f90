program example_scalar_bar
    use vtk_precision_m, only: rp, ip, vtk_id_kind => id
    use vtkDataArray_m, only: vtkDataArray
    use vtkPointData_m, only: vtkPointData
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkRenderer_m, only: vtkRenderer
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    implicit none
    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: grid
    type(vtkDataSetMapper) :: mapper
    type(vtkLookupTable) :: lut
    type(vtkScalarBarActor) :: bar
    type(vtkActor) :: actor
    type(vtkRenderer) :: renderer
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor
    integer :: choice, ios
    integer(vtk_id_kind) :: id
    character(32) :: mode

    call get_command_argument(1, mode)
    if (mode /= '--check') then
        print *, '1=temperature (100..350), 2=pressure (0..1)'
        read(*,*,iostat=ios) choice
        if (ios /= 0) error stop 'Invalid input'
        if (choice < 1 .or. choice > 2) error stop 'Select 1 or 2'
    end if

    call points%New()
    id=points%InsertNextPoint([0.0e0_rp,0.0e0_rp,0.0e0_rp])
    id=points%InsertNextPoint([1.0e0_rp,0.0e0_rp,0.0e0_rp])
    id=points%InsertNextPoint([1.0e0_rp,1.0e0_rp,0.0e0_rp])
    id=points%InsertNextPoint([0.0e0_rp,1.0e0_rp,0.0e0_rp])
    call grid%New()
    call grid%SetPoints(points)
    id=grid%ForVtkInsertNextTriangle(0_vtk_id_kind,1_vtk_id_kind,2_vtk_id_kind)
    id=grid%ForVtkInsertNextTriangle(0_vtk_id_kind,2_vtk_id_kind,3_vtk_id_kind)
    call populate_fields(grid)
    if (mode == '--check') then
        if (grid%GetNumberOfCells() /= 2) error stop 'Expected two cells'
        call check_field('temperature', [100._rp, 300._rp, 350._rp, 150._rp])
        call check_field('pressure', [0._rp, 1._rp, 1._rp, 0._rp])
        call grid%Delete()
        call points%Delete()
        print '(a)', 'SCALAR_FIELDS_PASS points=4 cells=2 values=8'
        stop
    end if

    call mapper%New()
    call mapper%SetInputData(grid)
    call mapper%ScalarVisibilityOn()
    call mapper%SetScalarModeToUsePointFieldData()
    if(choice == 1) then
        call mapper%SelectColorArray('temperature')
        call mapper%SetScalarRange(100.0e0_rp,350.0e0_rp)
    else
        call mapper%SelectColorArray('pressure')
        call mapper%SetScalarRange(0.0e0_rp,1.0e0_rp)
    end if
    call lut%New()
    if(choice == 1) then
        call lut%SetRange(100.0e0_rp,350.0e0_rp)
    else
        call lut%SetRange(0.0e0_rp,1.0e0_rp)
    end if
    call lut%Build()
    call mapper%SetLookupTable(lut)
    call bar%New()
    call bar%SetLookupTable(lut)
    call bar%SetNumberOfLabels(5)
    if(choice == 1) then
        call bar%SetTitle('Temperature')
    else
        call bar%SetTitle('Pressure')
    end if
    call actor%New()
    call actor%SetMapper(mapper)
    call renderer%New()
    call renderer%AddActor(actor)
    call renderer%AddActor2D(bar)
    call renderer%SetBackground(0.12e0_rp,0.16e0_rp,0.22e0_rp)
    call renderer%ResetCamera()
    call window%New()
    call window%SetSize(1000,750)
    call window%SetWindowName('ForVtk Scalar Bar')
    call window%SetOffScreenRendering(.false.)
    call window%AddRenderer(renderer)
    call interactor%New()
    call interactor%SetRenderWindow(window)
    call interactor%Initialize()
    call window%Render()
    call interactor%Start()
    call interactor%Delete()
    call window%Delete()
    call renderer%Delete()
    call bar%Delete()
    call actor%Delete()
    call mapper%Delete()
    call lut%Delete()
    call grid%Delete()
    call points%Delete()

contains

    subroutine check_field(name, expected)
        character(*), intent(in) :: name
        real(rp), intent(in) :: expected(4)
        type(vtkPointData) :: fields
        type(vtkDataArray) :: values
        integer(vtk_id_kind) :: i

        call grid%GetPointData(fields)
        call fields%GetArray(name, values)
        call fields%Delete()
        if (values%GetNumberOfComponents() /= 1) error stop 'Expected a scalar array'
        if (values%GetNumberOfTuples() /= 4) error stop 'Expected four tuples'
        do i = 0_vtk_id_kind, 3_vtk_id_kind
            ! All expected values are exactly representable in binary.
            if (values%GetComponent(i, 0_ip) /= expected(i+1)) error stop 'Incorrect scalar'
        end do
        call values%Delete()
    end subroutine check_field

    subroutine populate_fields(mesh)
        type(vtkUnstructuredGrid), intent(in) :: mesh
        type(vtkPoints) :: nodes
        type(vtkPointData) :: fields
        type(vtkDoubleArray) :: temperature, pressure
        real(rp) :: xyz(3)
        integer(vtk_id_kind) :: i, index
        integer(ip) :: slot
        logical :: ok

        call mesh%GetPoints(nodes)
        call mesh%GetPointData(fields)
        call temperature%New()
        call temperature%SetName('temperature')
        call temperature%SetNumberOfComponents(1_ip)
        call pressure%New()
        call pressure%SetName('pressure')
        call pressure%SetNumberOfComponents(1_ip)

        do i = 0_vtk_id_kind, mesh%GetNumberOfPoints() - 1_vtk_id_kind
            call nodes%GetPoint(i, xyz, ok)
            if (.not. ok) error stop 'Cannot read coordinates'
            index = temperature%InsertNextTuple([100._rp + 200._rp*xyz(1) + 50._rp*xyz(2)])
            if (index /= i) error stop 'Temperature insertion failed'
            index = pressure%InsertNextTuple([xyz(1)])
            if (index /= i) error stop 'Pressure insertion failed'
        end do

        ! Point data retains both arrays after local references are released.
        slot = fields%AddArray(temperature)
        if (slot < 0_ip) error stop 'Missing temperature'
        slot = fields%AddArray(pressure)
        if (slot < 0_ip) error stop 'Missing pressure'
        call pressure%Delete()
        call temperature%Delete()
        call fields%Delete()
        call nodes%Delete()
    end subroutine populate_fields
end program example_scalar_bar
