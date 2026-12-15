program test_mass_properties
    use vtk_precision_m, only: rp, id
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkPolyData_m, only: vtkPolyData
    use vtkFeatureEdges_m, only: vtkFeatureEdges
    use vtkMassProperties_m, only: vtkMassProperties
    implicit none

    type(vtkXMLPolyDataReader) :: reader
    type(vtkPolyData) :: surface, lines
    type(vtkFeatureEdges) :: edges
    type(vtkMassProperties) :: mass
    character(4096) :: path
    logical :: ok

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Read box'
    call reader%GetOutput(surface)
    call reader%Delete()
    if (surface%GetNumberOfCells() /= 12_id) error stop 'Triangle count'

    ! Check for open or non-manifold edges before measuring volume.
    call edges%New()
    call edges%SetInputData(surface)
    call edges%ExtractAllEdgeTypesOff()
    call edges%BoundaryEdgesOn()
    call edges%NonManifoldEdgesOn()
    call edges%Update()
    call edges%GetOutput(lines)
    call edges%Delete()
    if (lines%GetNumberOfCells() /= 0_id) error stop 'Invalid box edges'
    call lines%Delete()

    call mass%New()
    call mass%SetInputData(surface)
    call surface%Delete()
    call mass%Update()

    ! Translated 2 x 3 x 4 box with outward triangle winding.
    call check('area', mass%GetSurfaceArea(), 52._rp)
    call check('volume', mass%GetVolume(), 24._rp)
    call check('projected', mass%GetVolumeProjected(), 24._rp)
    call check('X', mass%GetVolumeX(), 24._rp)
    call check('Y', mass%GetVolumeY(), 24._rp)
    call check('Z', mass%GetVolumeZ(), 24._rp)
    call check('min area', mass%GetMinCellArea(), 3._rp)
    call check('max area', mass%GetMaxCellArea(), 6._rp)
    call mass%Delete()
    print *, 'MASS01_PASS triangles=12 area=52 volume=24 min_area=3 max_area=6'

contains
    subroutine check(name, value, expected)
        character(*), intent(in) :: name
        real(rp), intent(in) :: value, expected

        if (.not. (abs(value-expected) <= 128._rp*epsilon(1._rp)*expected)) then
            print *, name, value, expected
            error stop 'Mass properties mismatch'
        end if
    end subroutine
end program
