program example_interactive_hotkeys
    use vtk_precision_m, only: rp, vtk_id_kind => id
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkProperty_m, only: vtkProperty
    use vtkRenderer_m, only: vtkRenderer
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    use ForVtkDisplayHotkeys_m, only: ForVtkEnableDisplayModeHotkeys
    implicit none
    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: grid
    type(vtkDataSetMapper) :: mapper
    type(vtkActor) :: actor
    type(vtkProperty) :: property
    type(vtkRenderer) :: renderer
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor
    integer :: mode, status
    integer(vtk_id_kind) :: idx
    character(16) :: arg

    print *, 'Display mode: 1=Surface, 2=Wireframe, 3=Surface with Edges, 4=Points'
    print *, 'Enter mode number:'
    read(*,*,iostat=status) mode
    if (status /= 0 .or. mode < 1 .or. mode > 4) error stop 'Invalid mode (1..4)'

    call points%New()
    idx = points%InsertNextPoint([0.0e0_rp,0.0e0_rp,0.0e0_rp])
    idx = points%InsertNextPoint([1.0e0_rp,0.0e0_rp,0.0e0_rp])
    idx = points%InsertNextPoint([0.0e0_rp,1.0e0_rp,0.0e0_rp])
    call grid%New()
    call grid%SetPoints(points)
    idx = grid%ForVtkInsertNextTriangle(0_vtk_id_kind,1_vtk_id_kind,2_vtk_id_kind)
    call mapper%New()
    call mapper%SetInputData(grid)
    call actor%New()
    call actor%SetMapper(mapper)
    call actor%GetProperty(property)
    call apply_mode(property, mode)
    call renderer%New()
    call renderer%AddActor(actor)
    call renderer%SetBackground(0.12e0_rp,0.16e0_rp,0.22e0_rp)
    call renderer%ResetCamera()
call window%New()
    call window%SetSize(1000,750)
    call window%SetWindowName("ForVtk RC3-B7 Window")
call window%SetOffScreenRendering(.false.)
call window%AddRenderer(renderer)
    call interactor%New()
    call interactor%SetRenderWindow(window)
    if (.not. interactor%ForVtkHasRenderWindow()) error stop 'Interactor window binding failed'
    if (.not. ForVtkEnableDisplayModeHotkeys(interactor, actor)) error stop 'Hotkeys setup failed'
    print *, 'Press 1=Surface, 2=Wireframe, 3=Surface+Edges, 4=Points; close window to exit.'
    flush(6)
    call interactor%Initialize()
    print *, 'RC3-B6 CAMERA RESET / INITIALIZED; BEGIN RENDER'
    flush(6)
    call window%Render()
    print *, 'RC3-B6 INITIAL RENDER RETURNED'
    flush(6)
    call interactor%Start()
    call interactor%Delete()
    call window%Delete()
    call renderer%Delete()
    call property%Delete()
    call actor%Delete()
    call mapper%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'RC3-B6 INTERACTIVE HOTKEY WINDOW CLOSED'
contains
    subroutine apply_mode(p, m)
        type(vtkProperty), intent(inout) :: p
        integer, intent(in) :: m
        select case(m)
        case(1)
            call p%SetRepresentationToSurface()
            call p%SetEdgeVisibility(.false.)
        case(2)
            call p%SetRepresentationToWireframe()
            call p%SetEdgeVisibility(.false.)
        case(3)
            call p%SetRepresentationToSurface()
            call p%SetEdgeVisibility(.true.)
        case(4)
            call p%SetRepresentationToPoints()
            call p%SetEdgeVisibility(.false.)
        end select
    end subroutine
end program
