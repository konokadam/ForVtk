program example_slice_directions
    use vtk_precision_m, only: rp, ip, id
    use vtkCutter_m, only: vtkCutter
    use vtkPlane_m, only: vtkPlane
    use vtkPolyData_m, only: vtkPolyData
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
    type(vtkPolyData) :: output_grid
    type(vtkDoubleArray) :: temperature, pressure
    type(vtkPointData) :: point_data
    type(vtkProperty) :: prop
    type(vtkCamera) :: camera
    type(vtkCubeAxesActor) :: axes(2)
    type(vtkTextProperty) :: text_prop
    type(vtkCellData) :: cell_data
    type(vtkCutter) :: filter
    type(vtkPlane) :: plane
    type(vtkActor) :: framing_actor
    type(vtkDataSetMapper) :: mapper(2)
    type(vtkActor) :: actor(2)
    type(vtkRenderer) :: renderer(2)
    type(vtkScalarBarActor) :: bar(2)
    type(vtkLookupTable) :: lut
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor
    integer, parameter :: nx=24, ny=12, nz=8
    real(rp), parameter :: h=0.5_rp
    integer :: i,j,l,a
    integer(id) :: k, nodes(8), expected
    real(rp) :: xyz(3), bounds(6)
    character(len=32) :: option, mode
    integer(id) :: section_cells, section_points, pid
    type(vtkPoints) :: section_pts
    type(vtkPointData) :: section_pd
    type(vtkDoubleArray) :: section_temperature
    real(rp) :: v
    logical :: ok
    logical :: show_edges

    ! Optional diagnostic: compare surface rendering without cell edges.
    call get_command_argument(1, mode)
    call get_command_argument(2, option)
    if (len_trim(mode) == 0) mode = "multi-x"
    show_edges = trim(option) /= "--no-edges"
    print *, "SLICE_EDGE_VISIBILITY=", show_edges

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

    ! Select interior planes, avoiding coincident mesh faces.
    call plane%New()
    call filter%New()
    call filter%SetInputData(input_grid)
    select case (trim(mode))
    case ('multi-x')
        call plane%SetOrigin([0._rp, 0._rp, 0._rp])
        call plane%SetNormal([1._rp, 0._rp, 0._rp])
        call filter%GenerateValues(3_ip, 2.25_rp, 10.25_rp)
        section_cells = 288_id
        section_points = 351_id
    case ('y')
        call plane%SetOrigin([0._rp, 3.25_rp, 0._rp])
        call plane%SetNormal([0._rp, 1._rp, 0._rp])
        call filter%SetValue(0_ip, 0._rp)
        section_cells = 192_id
        section_points = 225_id
    case ('z')
        call plane%SetOrigin([0._rp, 0._rp, 2.25_rp])
        call plane%SetNormal([0._rp, 0._rp, 1._rp])
        call filter%SetValue(0_ip, 0._rp)
        section_cells = 288_id
        section_points = 325_id
    case default
        error stop 'Usage: multi-x | y | z [--no-edges]'
    end select
    call filter%SetCutFunction(plane)
    call filter%GenerateTrianglesOff()
    call filter%GenerateCutScalarsOff()
    call filter%Update()
    call filter%GetOutput(output_grid)
    if (input_grid%GetNumberOfCells() /= 2304_id) error stop 'Input cell count'
    if (input_grid%GetNumberOfPoints() /= 2925_id) error stop 'Input point count'
    if (output_grid%GetNumberOfCells() /= section_cells) error stop 'Section cell count'
    if (output_grid%GetNumberOfPoints() /= section_points) error stop 'Section point count'
    call output_grid%GetPoints(section_pts)
    call output_grid%GetPointData(section_pd)
    call section_pd%GetArray('Temperature', section_temperature)
    do pid = 0_id, section_points-1_id
        call section_pts%GetPoint(pid, xyz, ok)
        if (.not. ok) error stop 'Section point read'
        select case (trim(mode))
        case ('multi-x')
            if (minval(abs(xyz(1)-[2.25_rp,6.25_rp,10.25_rp])) > 1.e-6_rp) &
                error stop 'X section position'
        case ('y')
            if (abs(xyz(2)-3.25_rp) > 1.e-6_rp) error stop 'Y section position'
        case ('z')
            if (abs(xyz(3)-2.25_rp) > 1.e-6_rp) error stop 'Z section position'
        end select
        call section_temperature%GetValue(pid,v,ok)
        if (.not. ok) error stop 'Section scalar read'
        if (abs(v-100._rp*xyz(1)/12._rp) > 1.e-6_rp) error stop 'Section scalar interpolation'
    end do
    call section_temperature%Delete()
    call section_pd%Delete()
    call section_pts%Delete()
    print *, 'SLICE06_DATA_PASS mode=', trim(mode)
    print *, 'INPUT_CELLS=', input_grid%GetNumberOfCells()
    print *, 'OUTPUT_CELLS=', output_grid%GetNumberOfCells()
    print *, 'OUTPUT_POINTS=', output_grid%GetNumberOfPoints()

    ! Both views share the same full input scalar range and lookup table.
    call lut%New()
    call lut%SetRange(0._rp,100._rp)
    call lut%SetHueRange(0.667_rp,0._rp)
    call lut%Build()
    call mapper(1)%New()
    call mapper(2)%New()
    call mapper(1)%SetInputData(input_grid)
    call mapper(2)%SetInputData(output_grid)
    call window%New()
    call window%SetSize(1200,650)
    call window%SetWindowName('ForVtk Slice: input / '//trim(mode))
    do i = 1,2
        call mapper(i)%ScalarVisibilityOn()
        call mapper(i)%SetScalarModeToUsePointFieldData()
        call mapper(i)%SelectColorArray('Temperature')
        call mapper(i)%SetScalarRange(0._rp,100._rp)
        call mapper(i)%SetLookupTable(lut)
        call actor(i)%New()
        call actor(i)%SetMapper(mapper(i))
        call actor(i)%GetProperty(prop)
        call prop%SetEdgeVisibility(show_edges)
        call prop%Delete()
        call bar(i)%New()
        call bar(i)%SetLookupTable(lut)
        call bar(i)%SetNumberOfLabels(5)
        call renderer(i)%New()
        call renderer(i)%SetBackground(0.12_rp,0.16_rp,0.22_rp)
        call renderer(i)%SetViewport(0.5_rp*real(i-1,rp),0._rp,0.5_rp*real(i,rp),1._rp)
        call renderer(i)%AddActor(actor(i))
        call renderer(i)%AddActor2D(bar(i))
        call window%AddRenderer(renderer(i))
        ! Temporarily include the full mesh when framing the section.
        ! Make it transparent after camera setup so only the section is visible.
        if (i == 2) then
            call framing_actor%New()
            call framing_actor%SetMapper(mapper(1))
            call renderer(i)%AddActor(framing_actor)
        end if
        call renderer(i)%ResetCamera()
        call renderer(i)%GetActiveCamera(camera)
        ! Show physical coordinate bounds for visual diagnosis.
        bounds = [0._rp,12._rp,0._rp,6._rp,0._rp,4._rp]
        call axes(i)%New()
        call axes(i)%SetCamera(camera)
        call axes(i)%SetBounds(bounds)
        call axes(i)%SetXAxisRange(bounds(1:2))
        call axes(i)%SetYAxisRange(bounds(3:4))
        call axes(i)%SetZAxisRange(bounds(5:6))
        call axes(i)%SetXTitle('X')
        call axes(i)%SetYTitle('Y')
        call axes(i)%SetZTitle('Z')
        call axes(i)%SetFlyModeToClosestTriad()
        call axes(i)%SetScreenSize(8._rp)
        call axes(i)%DrawXGridlinesOff()
        call axes(i)%DrawYGridlinesOff()
        call axes(i)%DrawZGridlinesOff()
        do a = 0,2
            call axes(i)%GetTitleTextProperty(int(a,ip),text_prop)
            call text_prop%SetColor([1._rp,1._rp,1._rp])
            call text_prop%Delete()
            call axes(i)%GetLabelTextProperty(int(a,ip),text_prop)
            call text_prop%SetColor([1._rp,1._rp,1._rp])
            call text_prop%Delete()
        end do
        call renderer(i)%AddActor(axes(i))
        call camera%Azimuth(-35._rp)
        call camera%Elevation(25._rp)
        ! Leave room for the scalar bar in each viewport.
        call camera%ParallelProjectionOn()
        call camera%SetParallelScale(11._rp)
        print *, 'SLICE_PARALLEL_SCALE viewport=', i, camera%GetParallelScale()
        if (abs(camera%GetParallelScale()-11._rp) > 1.e-8_rp) &
            error stop 'Unexpected parallel scale'
        call camera%GetClippingRange(clipping_range)
        print *, 'SLICE_RANGE_BEFORE viewport=', i, clipping_range
        call renderer(i)%ResetCameraClippingRange()
        call camera%GetClippingRange(clipping_range)
        print *, 'SLICE_RANGE_AFTER viewport=', i, clipping_range
        if (clipping_range(1) <= 0._rp .or. clipping_range(2) <= clipping_range(1)) &
            error stop 'Invalid camera clipping range'
        if (i == 2) then
            call framing_actor%GetProperty(prop)
            call prop%SetOpacity(0._rp)
            call prop%Delete()
            call framing_actor%Delete()
        end if
        call camera%Delete()
    end do
    call bar(1)%SetTitle('Input: Temperature')
    call bar(2)%SetTitle('Slice: Temperature')
    call interactor%New()
    call interactor%SetRenderWindow(window)
    call interactor%Initialize()
    call window%Render()
    print *, 'SLICE_RENDER_RETURNED'
    call interactor%Start()

    ! Release references in reverse pipeline order.
    call interactor%Delete()
    call window%Delete()
    do i = 2,1,-1
        call renderer(i)%Delete()
        call axes(i)%Delete()
        call bar(i)%Delete()
        call actor(i)%Delete()
        call mapper(i)%Delete()
    end do
    call lut%Delete()
    call output_grid%Delete()
    call filter%Delete()
    call plane%Delete()
    call cell_data%Delete()
    call point_data%Delete()
    call pressure%Delete()
    call temperature%Delete()
    call input_grid%Delete()
    call points%Delete()
    print *, 'SLICE06_EXAMPLE_COMPLETED'
contains

    ! Convert structured indices to native zero-based VTK point IDs.
    pure function point_id(ix,iy,iz) result(pid)
        integer, intent(in) :: ix,iy,iz
        integer(id) :: pid
        pid = int(ix+(nx+1)*(iy+(ny+1)*iz),id)
    end function point_id
end program example_slice_directions
