program test_feature_edges
    use vtk_precision_m, only: rp, id
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkPolyData_m, only: vtkPolyData
    use vtkPoints_m, only: vtkPoints
    use vtkFeatureEdges_m, only: vtkFeatureEdges
    implicit none

    type(vtkFeatureEdges) :: edges
    type(vtkPolyData) :: lines

    call edges%New()
    call load_surface(1)
    call edges%ExtractAllEdgeTypesOff()
    call edges%BoundaryEdgesOn()
    if (.not. edges%GetBoundaryEdges()) error stop 'Boundary mode'
    call check_lines(4_id, 4_id)

    ! Only the common edge of the two perpendicular faces is sharp.
    call edges%BoundaryEdgesOff()
    call edges%SetFeatureEdges(.true.)
    call edges%SetFeatureAngle(45._rp)
    if (edges%GetFeatureAngle() /= 45._rp) error stop 'Angle'
    call check_lines(1_id, 2_id)
    call check_axis_edge()
    call edges%SetFeatureAngle(120._rp)
    call check_lines(0_id, 0_id)

    call edges%FeatureEdgesOff()
    call edges%ManifoldEdgesOn()
    call check_lines(1_id, 2_id)
    call check_axis_edge()

    ! A closed tetrahedron has six manifold edges and no boundary.
    call load_surface(2)
    call check_lines(6_id, 4_id)
    call edges%ManifoldEdgesOff()
    call edges%SetBoundaryEdges(.true.)
    call check_lines(0_id, 0_id)

    ! Three faces meet at the x-axis on this patch.
    call load_surface(3)
    call check_lines(7_id, 6_id)
    call edges%ExtractAllEdgeTypesOff()
    call edges%NonManifoldEdgesOn()
    if (.not. edges%GetNonManifoldEdges()) error stop 'Non-manifold mode'
    call check_lines(1_id, 2_id)
    call edges%Delete()
    call check_axis_edge()
    call lines%Delete()
    print '(a)', 'EDGES01_PASS folded_boundary=4 sharp=1 closed_boundary=0 manifold=6 nonmanifold=1 retained=1'

contains
    subroutine load_surface(index)
        integer, intent(in) :: index
        type(vtkXMLPolyDataReader) :: reader
        type(vtkPolyData) :: surface
        character(4096) :: path
        logical :: ok

        call get_command_argument(index, path)
        call reader%New()
        call reader%SetFileName(trim(path))
        call reader%Update(ok)
        if (.not. ok) error stop 'Read surface'
        call reader%GetOutput(surface)
        call reader%Delete()
        call edges%SetInputData(surface)
        call surface%Delete()
    end subroutine

    subroutine check_lines(count, points)
        integer(id), intent(in) :: count, points
        integer(id), allocatable :: ids(:)
        integer(id) :: i

        call edges%Update()
        call edges%GetOutput(lines)
        if (lines%GetNumberOfCells() /= count) error stop 'Edge count'
        if (lines%GetNumberOfPoints() /= points) error stop 'Point count'
        do i = 0_id, count - 1_id
            call lines%GetCellPointIds(i, ids)
            if (size(ids) /= 2) error stop 'Expected line'
            if (ids(1) == ids(2)) error stop 'Degenerate line'
        end do
    end subroutine

    subroutine check_axis_edge()
        type(vtkPoints) :: vertices
        integer(id), allocatable :: ids(:)
        real(rp) :: xyz(3,2)
        logical :: ok
        integer :: i

        call lines%GetCellPointIds(0_id, ids)
        if (size(ids) /= 2) error stop 'Missing edge'
        call lines%GetPoints(vertices)
        do i = 1, 2
            call vertices%GetPoint(ids(i), xyz(:,i), ok)
            if (.not. ok) error stop 'Endpoint'
        end do
        call vertices%Delete()
        if (any(xyz(2:3,:) /= 0._rp)) error stop 'Expected x-axis'
        if (minval(xyz(1,:)) /= 0._rp .or. maxval(xyz(1,:)) /= 1._rp) error stop 'Wrong extent'
    end subroutine
end program
