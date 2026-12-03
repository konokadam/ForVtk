program example_threshold
    use vtk_precision_m, only: rp, ip, id
    use vtkThreshold_m, only: vtkThreshold, THRESHOLD_BETWEEN
    use vtkDataObject_m, only: FIELD_ASSOCIATION_CELLS
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkCellData_m, only: vtkCellData
    use vtkCellType_m, only: VTK_TETRA
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkRenderer_m, only: vtkRenderer
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    implicit none

    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: input_grid, output_grid
    type(vtkDoubleArray) :: temperature
    type(vtkCellData) :: cell_data
    type(vtkThreshold) :: filter
    type(vtkDataSetMapper) :: mapper(2)
    type(vtkActor) :: actor(2)
    type(vtkRenderer) :: renderer(2)
    type(vtkScalarBarActor) :: bar(2)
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
        offset = [1.5_rp*real(i-1,rp),0._rp,0._rp]
        base = int(4*(i-1),id)
        do j = 1,4
            k = points%InsertNextPoint(xyz(:,j)+offset)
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

    ! Select whole cells whose Temperature is in the inclusive range [20,40].
    call filter%New()
    call filter%SetInputData(input_grid)
    call filter%SetInputArrayToProcess(0,0,0,FIELD_ASSOCIATION_CELLS,'Temperature')
    call filter%SetLowerThreshold(20._rp)
    call filter%SetUpperThreshold(40._rp)
    call filter%SetThresholdFunction(THRESHOLD_BETWEEN)
    call filter%Update()
    call filter%GetOutput(output_grid)
    if (input_grid%GetNumberOfCells() /= 5 .or. output_grid%GetNumberOfCells() /= 3) &
        error stop 'Unexpected cell count'
    print *, 'TH06_COUNTS_PASS input=5 output=3'

    ! Both views share the same full input scalar range and lookup table.
    call lut%New()
    call lut%SetRange(10._rp,50._rp)
    call lut%SetHueRange(0.667_rp,0._rp)
    call lut%Build()
    call mapper(1)%New()
    call mapper(2)%New()
    call mapper(1)%SetInputData(input_grid)
    call mapper(2)%SetInputData(output_grid)
    call window%New()
    call window%SetSize(1200,650)
    call window%SetWindowName('ForVtk Threshold: input (left) / selected (right)')
    do i = 1,2
        call mapper(i)%ScalarVisibilityOn()
        call mapper(i)%SetScalarModeToUseCellFieldData()
        call mapper(i)%SelectColorArray('Temperature')
        call mapper(i)%SetScalarRange(10._rp,50._rp)
        call mapper(i)%SetLookupTable(lut)
        call actor(i)%New()
        call actor(i)%SetMapper(mapper(i))
        call bar(i)%New()
        call bar(i)%SetLookupTable(lut)
        call bar(i)%SetNumberOfLabels(5)
        call renderer(i)%New()
        call renderer(i)%SetBackground(0.12_rp,0.16_rp,0.22_rp)
        call renderer(i)%SetViewport(0.5_rp*real(i-1,rp),0._rp,0.5_rp*real(i,rp),1._rp)
        call renderer(i)%AddActor(actor(i))
        call renderer(i)%AddActor2D(bar(i))
        call window%AddRenderer(renderer(i))
        call renderer(i)%ResetCamera()
    end do
    call bar(1)%SetTitle('Input: Temperature')
    call bar(2)%SetTitle('Selected: Temperature')
    call interactor%New()
    call interactor%SetRenderWindow(window)
    call interactor%Initialize()
    call window%Render()
    print *, 'TH06_RENDER_RETURNED'
    call interactor%Start()

    ! Release references in reverse pipeline order.
    call interactor%Delete()
    call window%Delete()
    do i = 2,1,-1
        call renderer(i)%Delete()
        call bar(i)%Delete()
        call actor(i)%Delete()
        call mapper(i)%Delete()
    end do
    call lut%Delete()
    call output_grid%Delete()
    call filter%Delete()
    call cell_data%Delete()
    call temperature%Delete()
    call input_grid%Delete()
    call points%Delete()
    print *, 'TH06_EXAMPLE_COMPLETED'
end program example_threshold
