program example_axes_3d
    use vtk_precision_m, only: rp, ip, id
    use vtkCubeAxesActor_m, only: vtkCubeAxesActor
    use vtkAxisActor_m, only: vtkAxisActor
    use vtkAxesActor_m, only: vtkAxesActor
    use vtkCamera_m, only: vtkCamera
    use vtkProperty_m, only: vtkProperty
    use vtkTextProperty_m, only: vtkTextProperty
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkCellData_m, only: vtkCellData
    use vtkCellType_m, only: VTK_TETRA
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkRenderer_m, only: vtkRenderer
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    use vtkStringArray_m, only: vtkStringArray
    implicit none

    type(vtkStringArray) :: labels
    character(8) :: label
    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: input_grid
    type(vtkDoubleArray) :: temperature
    type(vtkCellData) :: cell_data
    type(vtkCubeAxesActor) :: cube
    type(vtkAxisActor) :: axis
    type(vtkAxesActor) :: arrows
    type(vtkCamera) :: camera
    type(vtkProperty) :: prop
    type(vtkTextProperty) :: text_prop
    type(vtkDataSetMapper) :: mapper
    type(vtkActor) :: actor
    type(vtkRenderer) :: renderer
    type(vtkLookupTable) :: lut
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor
    real(rp), parameter :: xyz(3,4) = reshape([0._rp,0._rp,0._rp, &
        1._rp,0._rp,0._rp,0._rp,1._rp,0._rp,0._rp,0._rp,1._rp],[3,4])
    real(rp), parameter :: values(5) = [10._rp,20._rp,30._rp,40._rp,50._rp]
    real(rp) :: offset(3)
    integer :: i,j
    integer(id) :: base,k

    ! Construct five independent tetrahedra from Fortran arrays.
    call points%New()
    call input_grid%New()
    call temperature%New()
    call temperature%SetName('Temperature')
    call temperature%SetNumberOfComponents(1)
    do i = 1,5
        offset = [1._rp+1.5_rp*real(i-1,rp),0._rp,0._rp]
        base = int(4*(i-1),id)
        do j = 1,4
            k = points%InsertNextPoint(xyz(:,j)*[1._rp,2.5_rp,2.5_rp]+offset)
            if (k /= base+int(j-1,id)) error stop 'Point insertion failed'
        end do
        k = temperature%InsertNextTuple([values(i)])
        if (k /= int(i-1,id)) error stop 'Scalar insertion failed'
    end do
    call input_grid%SetPoints(points)
    do i = 1,5
        base = int(4*(i-1),id)
        k = input_grid%InsertNextCell(VTK_TETRA,[base,base+1_id,base+2_id,base+3_id])
        if (k /= int(i-1,id)) error stop 'Cell insertion failed'
    end do
    call input_grid%GetCellData(cell_data)
    if (cell_data%AddArray(temperature) < 0) error stop 'Array insertion failed'

    ! Color the mesh using its cell scalar array.
    call lut%New()
    call lut%SetRange(10._rp,50._rp)
    call lut%SetHueRange(0.667_rp,0._rp)
    call lut%Build()
    call mapper%New()
    call mapper%SetInputData(input_grid)
    call mapper%ScalarVisibilityOn()
    call mapper%SetScalarModeToUseCellFieldData()
    call mapper%SelectColorArray('Temperature')
    call mapper%SetScalarRange(10._rp,50._rp)
    call mapper%SetLookupTable(lut)
    call actor%New()
    call actor%SetMapper(mapper)
    call actor%GetProperty(prop)
    call prop%SetAmbient(0.35_rp)
    call prop%SetDiffuse(0.65_rp)
    call prop%Delete()
    call renderer%New()
    call renderer%SetBackground(0.12_rp,0.16_rp,0.22_rp)
    call renderer%AddActor(actor)
    call renderer%GetActiveCamera(camera)

    ! Cube axes: physical bounds and independently displayed ranges.
    call cube%New()
    call cube%SetCamera(camera)
    call cube%SetBounds([1._rp,8._rp,0._rp,2.5_rp,0._rp,2.5_rp])
    call cube%SetXAxisRange([100._rp,800._rp])
    call cube%SetYAxisRange([0._rp,250._rp])
    call cube%SetZAxisRange([0._rp,250._rp])
    call cube%SetXTitle('X (cm)')
    call cube%SetYTitle('Y (cm)')
    call cube%SetZTitle('Z (cm)')
    call cube%SetFlyModeToClosestTriad()
    call cube%SetScreenSize(8._rp)
    call cube%SetXLabelFormat('{:.0f}')
    call cube%SetYLabelFormat('{:.0f}')
    call cube%SetZLabelFormat('{:.0f}')
    call cube%DrawXGridlinesOn()
    call cube%DrawYGridlinesOn()
    call cube%DrawZGridlinesOn()
    call cube%GetXAxesGridlinesProperty(prop)
    call prop%SetColor([0.4_rp,0.5_rp,0.6_rp])
    call prop%Delete()
    call cube%GetYAxesGridlinesProperty(prop)
    call prop%SetColor([0.4_rp,0.5_rp,0.6_rp])
    call prop%Delete()
    call cube%GetZAxesGridlinesProperty(prop)
    call prop%SetColor([0.4_rp,0.5_rp,0.6_rp])
    call prop%Delete()
    do i = 0,2
        call cube%GetTitleTextProperty(int(i,ip),text_prop)
        call text_prop%SetColor([1._rp,1._rp,1._rp])
        call text_prop%Delete()
        call cube%GetLabelTextProperty(int(i,ip),text_prop)
        call text_prop%SetColor([0.9_rp,0.9_rp,0.9_rp])
        call text_prop%Delete()
    end do
    call renderer%AddActor(cube)

    ! Independent axis with explicit major and minor spacing.
    call axis%New()
    call axis%SetCamera(camera)
    call axis%SetBounds([1._rp,8._rp,-2._rp,0._rp,0._rp,1._rp])
    call axis%SetPoint1([1._rp,-2._rp,0._rp])
    call axis%SetPoint2([8._rp,-2._rp,0._rp])
    call axis%SetAxisTypeToX()
    call axis%SetRange([0._rp,7._rp])
    call axis%SetMajorStart(0_ip,1._rp)
    call axis%SetDeltaMajor(0_ip,1._rp)
    call axis%SetMajorRangeStart(0._rp)
    call axis%SetMinorRangeStart(0._rp)
    call axis%SetDeltaRangeMajor(1._rp)
    call axis%SetDeltaRangeMinor(0.25_rp)
    call axis%SetMajorTickSize(0.15_rp)
    call axis%SetMinorTickSize(0.07_rp)
    call axis%MinorTicksVisibleOn()
    ! Scale the world-space title and use a contrasting color.
    call axis%SetTitle("Major: 1 m; minor: 0.25 m")
    call axis%SetTitleScale(0.12_rp)
    call axis%GetTitleTextProperty(text_prop)
    call text_prop%SetColor([1._rp,1._rp,1._rp])
    call text_prop%Delete()
    call axis%TitleVisibilityOn()
    ! vtkAxisActor requires explicit label strings for a standalone axis.
    call labels%New()
    do i = 0,7
        write(label,'(i0)') i
        k = labels%InsertNextValue(trim(label))
        if (k /= int(i,id)) error stop 'Label insertion failed'
    end do
    call axis%SetLabels(labels)
    call axis%GetLabelTextProperty(text_prop)
    call text_prop%SetColor([0.9_rp,0.9_rp,0.9_rp])
    call text_prop%Delete()
    call axis%SetLabelScale(0.10_rp)
    call axis%LabelVisibilityOn()
    call axis%SetLabelFormat('{:.1f}')
    call renderer%AddActor(axis)

    ! Direction arrows at the world origin (not an orientation widget).
    call arrows%New()
    call arrows%SetTotalLength([0.65_rp,0.65_rp,0.65_rp])
    call arrows%ShaftTypeToCylinder()
    call arrows%TipTypeToCone()
    call arrows%AxisLabelsOff()
    call renderer%AddActor(arrows)

    call window%New()
    call window%SetSize(1200,750)
    call window%SetWindowName('ForVtk: 3D axes, grid and direction arrows')
    call window%AddRenderer(renderer)
    call renderer%ResetCamera()
    call camera%Azimuth(25._rp)
    call camera%Elevation(20._rp)
    call camera%Zoom(1.25_rp)
    call interactor%New()
    call interactor%SetRenderWindow(window)
    call interactor%Initialize()
    call window%Render()
    print *, 'AXES_3D_RENDER_RETURNED'
    call interactor%Start()

    call interactor%Delete()
    call window%Delete()
    call renderer%Delete()
    call arrows%Delete()
    call axis%Delete()
    call labels%Delete()
    call cube%Delete()
    call camera%Delete()
    call actor%Delete()
    call mapper%Delete()
    call lut%Delete()
    call cell_data%Delete()
    call temperature%Delete()
    call input_grid%Delete()
    call points%Delete()
    print *, 'AXES_3D_EXAMPLE_COMPLETED'
end program example_axes_3d
