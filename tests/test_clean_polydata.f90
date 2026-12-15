program test_clean_polydata
    use vtk_precision_m, only: rp, id
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkCleanPolyData_m, only: vtkCleanPolyData
    use vtkFeatureEdges_m, only: vtkFeatureEdges
    use vtkPolyData_m, only: vtkPolyData
    implicit none

    type(vtkXMLPolyDataReader) :: reader
    type(vtkCleanPolyData) :: clean
    type(vtkPolyData) :: surface, output
    character(4096) :: path
    logical :: ok

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Read patch'
    call reader%GetOutput(surface)
    call reader%Delete()

    call clean%New()
    call clean%SetInputData(surface)
    call surface%Delete()
    call clean%PointMergingOff()
    if (clean%GetPointMerging()) error stop 'Merging off'
    call check_surface(6_id, 6_id)

    ! The first pair coincides. The second pair is 0.001 apart.
    call clean%PointMergingOn()
    call clean%ToleranceIsAbsoluteOff()
    call clean%SetTolerance(0._rp)
    if (.not. clean%GetPointMerging()) error stop 'Merging on'
    if (clean%GetTolerance() /= 0._rp) error stop 'Exact tolerance'
    call check_surface(5_id, 6_id)

    call clean%ToleranceIsAbsoluteOn()
    call clean%SetAbsoluteTolerance(0.002_rp)
    if (.not. clean%GetToleranceIsAbsolute()) error stop 'Absolute mode'
    if (abs(clean%GetAbsoluteTolerance()-0.002_rp) > epsilon(1._rp)) error stop 'Absolute tolerance'
    call check_surface(4_id, 4_id)
    call clean%GetOutput(output)
    call clean%Delete()
    if (output%GetNumberOfPoints() /= 4_id) error stop 'Retained output'
    call output%Delete()
    print *, 'CLEAN01_PASS points=6,5,4 boundary=6,6,4 retained=1'

contains
    subroutine check_surface(points, boundary)
        integer(id), intent(in) :: points, boundary
        type(vtkFeatureEdges) :: edges
        type(vtkPolyData) :: patch, lines

        call clean%Update()
        call clean%GetOutput(patch)
        if (patch%GetNumberOfPoints() /= points) error stop 'Point count'
        if (patch%GetNumberOfCells() /= 2_id) error stop 'Cell count'

        call edges%New()
        call edges%SetInputData(patch)
        call patch%Delete()
        call edges%ExtractAllEdgeTypesOff()
        call edges%BoundaryEdgesOn()
        call edges%Update()
        call edges%GetOutput(lines)
        call edges%Delete()
        if (lines%GetNumberOfCells() /= boundary) error stop 'Boundary count'
        call lines%Delete()
    end subroutine
end program
