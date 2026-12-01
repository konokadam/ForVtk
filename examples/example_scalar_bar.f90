program example_scalar_bar
    use vtk_precision_m, only: rp, vtk_id_kind => id
    use ForVtkDemoScalars_m, only: ForVtkPopulateDemoScalars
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
    if(.not. ForVtkPopulateDemoScalars(grid)) error stop 'Demo scalar setup failed'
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
    call window%SetWindowName('ForVtk RC3-C2A Scalar Bar')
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
end program
