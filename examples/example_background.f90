program example_background
    use iso_c_binding, only: c_double
    use vtk_precision_m, only: rp, ip, vtk_id_kind => id
    use vtkCellType_m, only: VTK_TETRA
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkProperty_m, only: vtkProperty
    use vtkRenderer_m
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    implicit none

    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: grid
    type(vtkDataSetMapper) :: mapper
    type(vtkActor) :: actor
    type(vtkProperty) :: property
    type(vtkRenderer) :: renderer
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor
    real(rp), parameter :: rgb1(3) = [0.10_rp, 0.15_rp, 0.25_rp]
    real(rp), parameter :: rgb2(3) = [0.75_rp, 0.85_rp, 0.95_rp]
    real(rp), parameter :: xyz(3,4) = reshape([ &
        0._rp, 0._rp, 0._rp, 1._rp, 0._rp, 0._rp, &
        0._rp, 1._rp, 0._rp, 0._rp, 0._rp, 1._rp], [3,4])
    integer(ip), parameter :: modes(4) = [VTK_GRADIENT_VERTICAL, &
        VTK_GRADIENT_HORIZONTAL, VTK_GRADIENT_RADIAL_VIEWPORT_FARTHEST_SIDE, &
        VTK_GRADIENT_RADIAL_VIEWPORT_FARTHEST_CORNER]
    character(32), parameter :: names(0:4) = [character(32) :: &
        'Solid', 'Vertical', 'Horizontal', 'Radial farthest side', 'Radial farthest corner']
    integer :: i, choice, ios, dither
    integer(vtk_id_kind) :: idx
    character(32) :: arg

    ! Select one mode per run; closing the VTK window ends interaction.
    choice = 0
    dither = 1
    if (command_argument_count() > 2) error stop 'Usage: example_background [0..4] [0..1]'
    if (command_argument_count() >= 1) then
        call get_command_argument(1, arg)
        read(arg, *, iostat=ios) choice
        if (ios /= 0) error stop 'Invalid background mode'
    end if
    if (command_argument_count() == 2) then
        call get_command_argument(2, arg)
        read(arg, *, iostat=ios) dither
        if (ios /= 0) error stop 'Invalid dither option'
    end if
    if (choice < 0 .or. choice > 4) error stop 'Mode must be 0..4'
    if (dither < 0 .or. dither > 1) error stop 'Dither must be 0 or 1'

    ! Construct a tetrahedron directly from Fortran coordinates and connectivity.
    call points%New()
    do i = 1, 4
        idx = points%InsertNextPoint(xyz(:,i))
        if (idx /= int(i-1, vtk_id_kind)) error stop 'Point insertion failed'
    end do
    call grid%New()
    call grid%SetPoints(points)
    idx = grid%InsertNextCell(VTK_TETRA, [0_vtk_id_kind, 1_vtk_id_kind, &
                                        2_vtk_id_kind, 3_vtk_id_kind])
    if (idx /= 0) error stop 'Cell insertion failed'

    call mapper%New()
    call mapper%SetInputData(grid)
    call actor%New()
    call actor%SetMapper(mapper)
    call actor%GetProperty(property)
    call property%SetColor([0.95_c_double, 0.70_c_double, 0.25_c_double])
    call property%SetEdgeVisibility(.true.)

    ! Set both RGB colors using the two native-style overloads.
    call renderer%New()
    call renderer%SetBackground(rgb1(1), rgb1(2), rgb1(3))
    call renderer%SetBackground2(rgb2)
    call renderer%SetBackgroundAlpha(1._rp)
    call renderer%SetDitherGradient(dither == 1)
    if (choice == 0) then
        call renderer%GradientBackgroundOff()
    else
        call renderer%SetGradientMode(modes(choice))
        call renderer%GradientBackgroundOn()
    end if

    ! Read back the settings before rendering.
    print *, 'Mode: ', trim(names(choice))
    print *, 'Background: ', renderer%GetBackground()
    print *, 'Background2: ', renderer%GetBackground2()
    print *, 'Alpha: ', renderer%GetBackgroundAlpha()
    print *, 'Dither: ', renderer%GetDitherGradient()
    call renderer%AddActor(actor)
    call renderer%ResetCamera()
    call window%New()
    call window%AddRenderer(renderer)
    call window%SetSize(900, 600)
    call window%SetWindowName('ForVtk Background - '//trim(names(choice)))
    call interactor%New()
    call interactor%SetRenderWindow(window)
    call interactor%Initialize()
    call window%Render()
    print *, 'BG06_RENDER_RETURNED mode=', choice
    call interactor%Start()

    ! Release references in reverse pipeline order.
    call interactor%Delete()
    call window%Delete()
    call renderer%Delete()
    call property%Delete()
    call actor%Delete()
    call mapper%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'BG06_EXAMPLE_COMPLETED mode=', choice
end program example_background
