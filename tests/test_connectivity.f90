program test_connectivity
    use vtk_precision_m, only: ip, id
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkCleanPolyData_m, only: vtkCleanPolyData
    use vtkConnectivityFilter_m, only: vtkConnectivityFilter
    use vtkPolyData_m, only: vtkPolyData
    implicit none

    type(vtkXMLPolyDataReader) :: reader
    type(vtkConnectivityFilter) :: regions
    type(vtkCleanPolyData) :: clean
    type(vtkPolyData) :: surface, output, compact
    character(4096) :: path
    logical :: ok

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Read islands'
    call reader%GetOutput(surface)
    call reader%Delete()

    call regions%New()
    call regions%SetInputData(surface)
    call surface%Delete()
    call regions%SetExtractionModeToAllRegions()
    call regions%ColorRegionsOn()
    call regions%Update()
    if (.not. regions%GetColorRegions()) error stop 'Color regions'
    if (regions%GetNumberOfExtractedRegions() /= 2_ip) error stop 'Region count'
    call regions%GetOutput(output)
    if (output%GetNumberOfCells() /= 3_id) error stop 'All regions'
    call output%Delete()

    ! The first triangle has more area. The square has more cells.
    call regions%ColorRegionsOff()
    call regions%SetExtractionModeToLargestRegion()
    call regions%Update()
    if (regions%GetColorRegions()) error stop 'Color off'
    call regions%GetOutput(output)
    call regions%Delete()
    if (output%GetNumberOfCells() /= 2_id) error stop 'Largest region'

    ! Connectivity may keep unused points. Remove them before counting.
    call clean%New()
    call clean%SetInputData(output)
    call output%Delete()
    call clean%PointMergingOff()
    call clean%Update()
    call clean%GetOutput(compact)
    call clean%Delete()
    if (compact%GetNumberOfPoints() /= 4_id) error stop 'Square points'
    if (compact%GetNumberOfCells() /= 2_id) error stop 'Square cells'
    call compact%Delete()
    print *, 'CONN01_PASS regions=2 all_cells=3 largest_cells=2 compact_points=4'
end program
