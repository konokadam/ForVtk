program example_isovolume_comparison
    use vtk_precision_m, only: rp, ip, id
    use vtkTableBasedClipDataSet_m, only: vtkTableBasedClipDataSet
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkCellData_m, only: vtkCellData
    use vtkProperty_m, only: vtkProperty
    use vtkCamera_m, only: vtkCamera
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkRenderer_m, only: vtkRenderer
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    use vtkXMLUnstructuredGridReader_m
    use vtkThreshold_m, only: vtkThreshold, THRESHOLD_BETWEEN
    use vtkDataObject_m, only: FIELD_ASSOCIATION_POINTS, FIELD_ASSOCIATION_CELLS
    use vtkIntegrateAttributes_m
    use vtkDataArray_m
    implicit none

    real(rp), parameter :: lower=4.1_rp, upper=5.3_rp
    type(vtkUnstructuredGrid) :: grid, intermediate, band, selected
    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkTableBasedClipDataSet) :: first, second
    type(vtkThreshold) :: threshold
    character(4096) :: path, option
    logical :: ok
    real(rp) :: band_volume, selected_volume

    call get_command_argument(1,path)
    call get_command_argument(2,option)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read comparison mesh'
    call reader%GetOutput(grid)
    if (grid%GetNumberOfCells() /= 2304_id) error stop 'Expected 2304 cells'

    ! The point field S=x+y/2 varies continuously through each hexahedron.
    call first%New()
    call first%SetInputData(grid)
    call first%SetInputArrayToProcess(0_ip,0_ip,0_ip,FIELD_ASSOCIATION_POINTS,'S')
    call first%SetValue(lower)
    call first%InsideOutOff()
    call first%Update()
    call first%GetOutput(intermediate)
    call second%New()
    call second%SetInputData(intermediate)
    call second%SetInputArrayToProcess(0_ip,0_ip,0_ip,FIELD_ASSOCIATION_POINTS,'S')
    call second%SetValue(upper)
    call second%InsideOutOn()
    call second%Update()
    call second%GetOutput(band)

    ! The cell field with the same name stores S at the cell center.
    call threshold%New()
    call threshold%SetInputData(grid)
    call threshold%SetInputArrayToProcess(0_ip,0_ip,0_ip,FIELD_ASSOCIATION_CELLS,'S')
    call threshold%SetLowerThreshold(lower)
    call threshold%SetUpperThreshold(upper)
    call threshold%SetThresholdFunction(THRESHOLD_BETWEEN)
    call threshold%Update()
    call threshold%GetOutput(selected)

    band_volume = volume(band)
    selected_volume = volume(selected)
    if (.not. (abs(band_volume-28.8_rp)<1.e-4_rp)) error stop 'Unexpected continuous band volume'
    if (selected%GetNumberOfCells()/=240_id) error stop 'Unexpected whole cell count'
    if (.not. (abs(selected_volume-30._rp)<1.e-4_rp)) error stop 'Unexpected whole cell volume'
    print '(a,f8.4,a,f8.4)', 'ISO05_PASS point_volume=',band_volume,' cell_volume=',selected_volume
    if (trim(option)/='--no-gui') call show_comparison()
    call selected%Delete()
    call threshold%Delete()
    call band%Delete()
    call second%Delete()
    call intermediate%Delete()
    call first%Delete()
    call grid%Delete()
    call reader%Delete()

contains
    function volume(mesh) result(value)
        type(vtkUnstructuredGrid), intent(in) :: mesh
        type(vtkUnstructuredGrid) :: total
        type(vtkIntegrateAttributes) :: integral
        type(vtkCellData) :: cells
        type(vtkDataArray) :: measure
        real(rp) :: value

        call integral%New()
        call integral%SetInputData(mesh)
        call integral%Update()
        call integral%GetOutput(total)
        call total%GetCellData(cells)
        call cells%GetArray('Volume',measure)
        if (measure%GetNumberOfTuples()/=1_id) error stop 'Missing volume'
        value=measure%GetComponent(0_id,0_ip)
        call measure%Delete()
        call cells%Delete()
        call total%Delete()
        call integral%Delete()
    end function

    subroutine show_comparison()
        type(vtkDataSetMapper) :: mapper(2)
        type(vtkActor) :: actor(2)
        type(vtkRenderer) :: renderer(2)
        type(vtkScalarBarActor) :: bar(2)
        type(vtkLookupTable) :: lut
        type(vtkRenderWindow) :: window
        type(vtkRenderWindowInteractor) :: interactor
        type(vtkProperty) :: prop
        type(vtkCamera) :: camera
        integer :: i
        call lut%New()
        call lut%SetRange(lower,upper)
        call lut%SetHueRange(0.667_rp,0._rp)
        call lut%Build()
        call mapper(1)%New()
        call mapper(2)%New()
        call mapper(1)%SetInputData(band)
        call mapper(2)%SetInputData(selected)
        call window%New()
        call window%SetSize(1200,650)
        call window%SetWindowName('Point isovolume / Whole-cell threshold')
        do i = 1,2
            call mapper(i)%ScalarVisibilityOn()
            if (i==1) then
                call mapper(i)%SetScalarModeToUsePointFieldData()
            else
                call mapper(i)%SetScalarModeToUseCellFieldData()
            end if
            call mapper(i)%SelectColorArray('S')
            call mapper(i)%SetScalarRange(lower,upper)
            call mapper(i)%SetLookupTable(lut)
            call actor(i)%New()
            call actor(i)%SetMapper(mapper(i))
            call actor(i)%GetProperty(prop)
            call prop%SetEdgeVisibility(.true.)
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
            call renderer(i)%ResetCamera()
            call renderer(i)%GetActiveCamera(camera)

            call camera%SetFocalPoint([3.2_rp,3._rp,2._rp])
            call camera%SetPosition([12._rp,-10._rp,10._rp])
            call camera%SetViewUp([0._rp,0._rp,1._rp])
            call camera%ParallelProjectionOn()
            call camera%SetParallelScale(5._rp)
            call renderer(i)%ResetCameraClippingRange()
            call camera%Delete()
        end do
        call bar(1)%SetTitle('Point S')
        call bar(2)%SetTitle('Cell S')
        call interactor%New()
        call interactor%SetRenderWindow(window)
        call interactor%Initialize()
        call window%Render()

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
    end subroutine
end program
