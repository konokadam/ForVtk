program example_point_cell_coloring
    use vtk_precision_m, only: rp, vtk_id_kind => id
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkRenderer_m, only: vtkRenderer
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    use ForVtkDisplayHotkeys_m, only: ForVtkEnableDisplayModeHotkeys
    use ForVtkScalarHotkeys_m, only: ForVtkEnableScalarHotkeys, ForVtkEnableAssociationHotkeys
    implicit none
    type(vtkDoubleArray) :: temperature, pressure
    type(vtkPointData) :: point_data
    type(vtkCellData) :: cell_data
    type(vtkDoubleArray) :: cell_temperature, cell_pressure
    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: grid
    type(vtkDataSetMapper) :: mapper
    type(vtkLookupTable) :: lut
    type(vtkScalarBarActor) :: bar
    type(vtkActor) :: actor
    type(vtkRenderer) :: renderer
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor
    integer :: choice, ios, n
    real(rp) :: xy(2,4)
    integer(vtk_id_kind) :: id
    print *, 'RC3-C1: 1=temperature (100..350), 2=pressure (0..1)'
    read(*,*,iostat=ios) choice
    if (ios /= 0) error stop 'Invalid input'
    if (choice < 1 .or. choice > 2) error stop 'Select 1 or 2'
    call points%New()
    id=points%InsertNextPoint([0.0e0_rp,0.0e0_rp,0.0e0_rp])
    id=points%InsertNextPoint([1.0e0_rp,0.0e0_rp,0.0e0_rp])
    id=points%InsertNextPoint([1.0e0_rp,1.0e0_rp,0.0e0_rp])
    id=points%InsertNextPoint([0.0e0_rp,1.0e0_rp,0.0e0_rp])
    call grid%New()
    call grid%SetPoints(points)
    id=grid%ForVtkInsertNextTriangle(0_vtk_id_kind,1_vtk_id_kind,2_vtk_id_kind)
    id=grid%ForVtkInsertNextTriangle(0_vtk_id_kind,2_vtk_id_kind,3_vtk_id_kind)
    ! Build scalar arrays using the public VTK Fortran API, not a demo bridge.
    xy(:,1) = [0.0e0_rp, 0.0e0_rp]
    xy(:,2) = [1.0e0_rp, 0.0e0_rp]
    xy(:,3) = [1.0e0_rp, 1.0e0_rp]
    xy(:,4) = [0.0e0_rp, 1.0e0_rp]
    call temperature%New()
    call temperature%SetName('temperature')
    call temperature%SetNumberOfComponents(1)
    call pressure%New()
    call pressure%SetName('pressure')
    call pressure%SetNumberOfComponents(1)
    do n = 1, 4
        id = temperature%InsertNextTuple([100.0e0_rp + 200.0e0_rp*xy(1,n) + 50.0e0_rp*xy(2,n)])
        if (id /= int(n-1,kind=vtk_id_kind)) error stop 'Temperature tuple insertion failed'
        id = pressure%InsertNextTuple([xy(1,n)])
        if (id /= int(n-1,kind=vtk_id_kind)) error stop 'Pressure tuple insertion failed'
    end do
    call grid%GetPointData(point_data)
    if (point_data%AddArray(temperature) < 0) error stop 'Temperature AddArray failed'
    if (point_data%AddArray(pressure) < 0) error stop 'Pressure AddArray failed'
    ! GetPointData returns an independent copy: commit the populated data to the grid.
! RC3-C5: GetPointData() artık grid'in gerçek PointData nesnesine erişiyor.
! call grid%ForVtkCopyPointData(point_data)
    call cell_temperature%New()
    call cell_temperature%SetName('temperature')
    call cell_temperature%SetNumberOfComponents(1)
    id=cell_temperature%InsertNextTuple([175.0e0_rp])
    if (id /= 0_vtk_id_kind) error stop 'Cell temperature 0'
    id=cell_temperature%InsertNextTuple([300.0e0_rp])
    if (id /= 1_vtk_id_kind) error stop 'Cell temperature 1'
    call cell_pressure%New()
    call cell_pressure%SetName('pressure')
    call cell_pressure%SetNumberOfComponents(1)
    id=cell_pressure%InsertNextTuple([0.2e0_rp])
    if (id /= 0_vtk_id_kind) error stop 'Cell pressure 0'
    id=cell_pressure%InsertNextTuple([0.8e0_rp])
    if (id /= 1_vtk_id_kind) error stop 'Cell pressure 1'
    call grid%GetCellData(cell_data)
    if (cell_data%AddArray(cell_temperature) < 0) error stop 'Cell temperature AddArray'
    if (cell_data%AddArray(cell_pressure) < 0) error stop 'Cell pressure AddArray'
    print *, 'RC3-C7: point and cell arrays populated.' 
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
    call window%SetWindowName('ForVtk RC3-C7 Point/Cell Interactive Coloring')
    call window%SetOffScreenRendering(.false.)
    call window%AddRenderer(renderer)
    call interactor%New()
    call interactor%SetRenderWindow(window)
    if (.not. ForVtkEnableDisplayModeHotkeys(interactor, actor)) error stop 'Display hotkeys failed'
    if (.not. ForVtkEnableScalarHotkeys(interactor, mapper, lut, bar)) error stop 'Scalar hotkeys failed'
    if (.not. ForVtkEnableAssociationHotkeys(interactor, mapper)) error stop 'Association hotkeys failed'
    print *, '1..4: display mode; T/P: variable; B: scalar bar; N: point; H: cell'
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
    call cell_data%Delete()
    call cell_temperature%Delete()
    call cell_pressure%Delete()
    call point_data%Delete()
    call temperature%Delete()
    call pressure%Delete()
    call grid%Delete()
    call points%Delete()
end program
