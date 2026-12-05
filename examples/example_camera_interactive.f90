module camera_interactive_m
    use iso_c_binding, only: c_char, c_ptr, c_int
    use iso_fortran_env, only: output_unit
    use vtk_precision_m, only: rp, ip, id
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkCellData_m, only: vtkCellData
    use vtkCellType_m, only: VTK_HEXAHEDRON
    use vtkPointData_m, only: vtkPointData
    use vtkProperty_m, only: vtkProperty
    use vtkCubeAxesActor_m, only: vtkCubeAxesActor
    use vtkTextProperty_m, only: vtkTextProperty
    use vtkCamera_m, only: vtkCamera
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkRenderer_m, only: vtkRenderer
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    implicit none
    real(rp) :: clipping_range(2)

    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: input_grid
    type(vtkDoubleArray) :: temperature, pressure
    type(vtkPointData) :: point_data
    type(vtkProperty) :: prop
    type(vtkCamera) :: camera
    type(vtkCubeAxesActor) :: axes
    type(vtkTextProperty) :: text_prop
    type(vtkCellData) :: cell_data
    type(vtkDataSetMapper) :: mapper
    type(vtkActor) :: actor
    type(vtkRenderer) :: renderer
    type(vtkScalarBarActor) :: bar
    type(vtkLookupTable) :: lut
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor
    integer, parameter :: nx=24, ny=12, nz=8
    real(rp), parameter :: h=0.5_rp
    integer :: i,j,l,a
    integer(id) :: k, nodes(8), expected
    real(rp) :: xyz(3), bounds(6)
    character(len=32) :: option, mode
    logical :: show_edges

    real(rp), parameter :: center(3) = [6._rp, 3._rp, 2._rp]
    real(rp) :: offset(3), up(3), direction(3), focal(3)
    real(rp), parameter :: scale = 11._rp, radius = 30._rp

    integer(id) :: observer_tag
    integer :: visits(8) = 0
contains
    subroutine run_example()
    mode = "isometric"
    call get_command_argument(1, option)
    show_edges = trim(option) /= '--no-edges'

    ! Create one conforming hexahedral mesh with shared point IDs.
    call points%New()
    call input_grid%New()
    call temperature%New()
    call temperature%SetName('Temperature')
    call temperature%SetNumberOfComponents(1)
    call pressure%New()
    call pressure%SetName('Pressure')
    call pressure%SetNumberOfComponents(1)
    do l=0,nz
        do j=0,ny
            do i=0,nx
                xyz = h*real([i,j,l],rp)
                k = points%InsertNextPoint(xyz)
                if (k /= point_id(i,j,l)) error stop 'Point insertion failed'
                k = temperature%InsertNextTuple([100._rp*xyz(1)/12._rp])
                if (k /= point_id(i,j,l)) error stop 'Temperature insertion failed'
            end do
        end do
    end do
    call input_grid%SetPoints(points)
    expected = 0_id
    do l=0,nz-1
        do j=0,ny-1
            do i=0,nx-1
                ! Native VTK hexahedron ordering: lower face, then upper face.
                nodes = [point_id(i,j,l), point_id(i+1,j,l), &
                         point_id(i+1,j+1,l), point_id(i,j+1,l), &
                         point_id(i,j,l+1), point_id(i+1,j,l+1), &
                         point_id(i+1,j+1,l+1), point_id(i,j+1,l+1)]
                k = input_grid%InsertNextCell(VTK_HEXAHEDRON,nodes)
                if (k /= expected) error stop 'Cell insertion failed'
                k = pressure%InsertNextTuple([100._rp+real(j,rp)])
                if (k /= expected) error stop 'Pressure insertion failed'
                expected = expected+1_id
            end do
        end do
    end do
    call input_grid%GetPointData(point_data)
    if (point_data%AddArray(temperature) < 0) error stop 'PointData insertion failed'
    call input_grid%GetCellData(cell_data)
    if (cell_data%AddArray(pressure) < 0) error stop 'CellData insertion failed'

    if (input_grid%GetNumberOfCells() /= 2304_id) error stop 'Cell count'
    if (input_grid%GetNumberOfPoints() /= 2925_id) error stop 'Point count'
    call lut%New()
    call lut%SetRange(0._rp,100._rp)
    call lut%SetHueRange(0.667_rp,0._rp)
    call lut%Build()
    call mapper%New()
    call mapper%SetInputData(input_grid)
    call window%New()
    call window%SetSize(1000,650)
    call window%SetWindowName('ForVtk Camera: '//trim(mode))
    call mapper%ScalarVisibilityOn()
    call mapper%SetScalarModeToUsePointFieldData()
    call mapper%SelectColorArray('Temperature')
    call mapper%SetScalarRange(0._rp,100._rp)
    call mapper%SetLookupTable(lut)
    call actor%New()
    call actor%SetMapper(mapper)
    call actor%GetProperty(prop)
    call prop%SetEdgeVisibility(show_edges)
    call prop%Delete()
    call bar%New()
    call bar%SetLookupTable(lut)
    call bar%SetNumberOfLabels(5)
    call renderer%New()
    call renderer%SetBackground(0.12_rp,0.16_rp,0.22_rp)
    call renderer%AddActor(actor)
    call renderer%AddActor2D(bar)
    call window%AddRenderer(renderer)
    call renderer%ResetCamera()
    call renderer%GetActiveCamera(camera)
    ! Show physical coordinate bounds for visual diagnosis.
    bounds = [0._rp,12._rp,0._rp,6._rp,0._rp,4._rp]
    call axes%New()
    call axes%SetCamera(camera)
    call axes%SetBounds(bounds)
    call axes%SetXAxisRange(bounds(1:2))
    call axes%SetYAxisRange(bounds(3:4))
    call axes%SetZAxisRange(bounds(5:6))
    call axes%SetXTitle('X')
    call axes%SetYTitle('Y')
    call axes%SetZTitle('Z')
    call axes%SetFlyModeToClosestTriad()
    call axes%SetScreenSize(8._rp)
    call axes%DrawXGridlinesOff()
    call axes%DrawYGridlinesOff()
    call axes%DrawZGridlinesOff()
    do a = 0,2
        call axes%GetTitleTextProperty(int(a,ip),text_prop)
        call text_prop%SetColor([1._rp,1._rp,1._rp])
        call text_prop%Delete()
        call axes%GetLabelTextProperty(int(a,ip),text_prop)
        call text_prop%SetColor([1._rp,1._rp,1._rp])
        call text_prop%Delete()
    end do
    call renderer%AddActor(axes)
    call bar%SetTitle('Temperature')
    call interactor%New()
    call interactor%SetRenderWindow(window)
    call interactor%Initialize()
    observer_tag = interactor%ForVtkAddCharObserver(on_key)
    if (observer_tag <= 0_id) error stop "Observer registration"
    call apply_direction("isometric")
    print *, "Keys 1-8: +X -X +Y -Y +Z -Z isometric custom"
    print *, "VIEW06B_READY"
    call interactor%Start()

    call interactor%RemoveObserver(observer_tag)
    print *, "VIEW06B_KEY_VISITS=", visits
    if (all(visits > 0)) print *, "VIEW06B_ALL_KEYS_PASS"
    print *, 'VIEW06C_CLEANUP_BEGIN interactor'
    flush(output_unit)
    call interactor%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN window'
    flush(output_unit)
    call window%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN renderer'
    flush(output_unit)
    call renderer%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN axes'
    flush(output_unit)
    call axes%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN camera'
    flush(output_unit)
    call camera%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN bar'
    flush(output_unit)
    call bar%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN actor'
    flush(output_unit)
    call actor%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN mapper'
    flush(output_unit)
    call mapper%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN lut'
    flush(output_unit)
    call lut%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN cell_data'
    flush(output_unit)
    call cell_data%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN point_data'
    flush(output_unit)
    call point_data%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN pressure'
    flush(output_unit)
    call pressure%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN temperature'
    flush(output_unit)
    call temperature%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN input_grid'
    flush(output_unit)
    call input_grid%Delete()
    print *, 'VIEW06C_CLEANUP_BEGIN points'
    flush(output_unit)
    call points%Delete()
    print *, 'VIEW06B_EXAMPLE_COMPLETED'
    end subroutine run_example

    integer(c_int) function on_key(key, context) bind(C) result(consumed)
        integer(c_int), value :: key
        type(c_ptr), value :: context
        integer :: index
        character(len=9), parameter :: names(8) = [character(len=9) :: &
            '+X', '-X', '+Y', '-Y', '+Z', '-Z', 'isometric', 'custom']

        consumed = 0_c_int
        if (key < iachar('1', kind=c_int) .or. key > iachar('8', kind=c_int)) return
        index = key - iachar('1', kind=c_int) + 1
        if (index == 0) return
        call apply_direction(trim(names(index)))
        visits(index) = visits(index) + 1
        consumed = 1_c_int
    end function on_key

    subroutine apply_direction(name)
        character(len=*), intent(in) :: name
        mode = name
        up = [0._rp, 0._rp, 1._rp]
        select case (name)
        case ('+X')
            offset = [1._rp, 0._rp, 0._rp]
        case ('-X')
            offset = [-1._rp, 0._rp, 0._rp]
        case ('+Y')
            offset = [0._rp, 1._rp, 0._rp]
        case ('-Y')
            offset = [0._rp, -1._rp, 0._rp]
        case ('+Z')
            offset = [0._rp, 0._rp, 1._rp]
            up = [0._rp, 1._rp, 0._rp]
        case ('-Z')
            offset = [0._rp, 0._rp, -1._rp]
            up = [0._rp, 1._rp, 0._rp]
        case ('isometric')
            offset = [1._rp, 1._rp, 1._rp]
        case ('custom')
            offset = [2._rp, -3._rp, 4._rp]
        case default
            error stop 'Invalid direction'
        end select
        offset = offset / norm2(offset)
    call camera%SetFocalPoint(center)
    call camera%SetPosition(center + radius * offset)
    call camera%SetViewUp(up)
    call camera%OrthogonalizeViewUp()
    call camera%ParallelProjectionOn()
    call camera%SetParallelScale(scale)
    call renderer%ResetCameraClippingRange()
    call camera%GetClippingRange(clipping_range)
    call camera%GetDirectionOfProjection(direction)
    call camera%GetFocalPoint(focal)
    if (.not. all(abs(direction + offset) < 1.e-6_rp)) error stop 'Direction'
    if (.not. all(abs(focal - center) < 1.e-6_rp)) error stop 'Focal point'
    if (.not. camera%GetParallelProjection()) error stop 'Projection'
    if (abs(camera%GetParallelScale()-scale) > 1.e-6_rp) error stop 'Scale'
    if (clipping_range(1) <= 0._rp .or. clipping_range(2) <= clipping_range(1)) &
        error stop 'Clipping range'
    print *, 'VIEW06B_DIRECTION_PASS ', trim(mode)
    print *, 'DIRECTION=', direction
    print *, 'PARALLEL_SCALE=', camera%GetParallelScale()
    print *, 'CLIPPING_RANGE=', clipping_range
        call window%SetWindowName('ForVtk Camera: '//trim(mode))
        call window%Render()
    end subroutine apply_direction


    ! Convert structured indices to native zero-based VTK point IDs.
    pure function point_id(ix,iy,iz) result(pid)
        integer, intent(in) :: ix,iy,iz
        integer(id) :: pid
        pid = int(ix+(nx+1)*(iy+(ny+1)*iz),id)
    end function point_id
end module camera_interactive_m

program example_camera_interactive
    use camera_interactive_m, only: run_example
    implicit none
    call run_example()
end program example_camera_interactive
