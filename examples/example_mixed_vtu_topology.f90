program example_mixed_vtu_topology

    use vtkCellType_m, only: VTK_LINE, VTK_TRIANGLE, VTK_QUAD, VTK_TETRA, VTK_HEXAHEDRON
    use vtk_precision_m, only: rp, id
    use vtkDataExtraction_m, only: GetPointsArray, GetUnstructuredGridTopology
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkXMLUnstructuredGridWriter_m, only: vtkXMLUnstructuredGridWriter
    use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader

    implicit none

    integer :: i, j, first, last
    integer, parameter :: nPoints = 21
    integer, parameter :: nCells = 5
    integer, parameter :: expectedTypes(nCells) =  &
        [VTK_LINE, VTK_TRIANGLE, VTK_QUAD, VTK_TETRA, VTK_HEXAHEDRON]
    integer(id), parameter :: expectedOffsets(0:nCells) = [0_id, 2_id, 5_id, 9_id, 13_id, 21_id]
    integer(id), parameter :: expectedConnectivity(nPoints) = [(int(i, id), i = 0, nPoints - 1)]

    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: sourceGrid, loadedGrid
    type(vtkXMLUnstructuredGridWriter) :: writer
    type(vtkXMLUnstructuredGridReader) :: reader
    real(rp), allocatable :: xyz(:,:)
    integer(id), allocatable :: offsets(:), connectivity(:)
    integer, allocatable :: cellTypes(:)
    integer(id) :: inserted
    logical :: ok

    call points%New()
    do i = 0, nPoints - 1
        inserted = points%InsertNextPoint([real(i, rp), real(mod(i, 4), rp), 0.0_rp])
        if (inserted /= int(i, id)) error stop 'point insertion'
    end do

    call sourceGrid%New()
    call sourceGrid%SetPoints(points)

    do i = 1, nCells
        first = int(expectedOffsets(i - 1)) + 1
        last = int(expectedOffsets(i))
        inserted = sourceGrid%InsertNextCell(expectedTypes(i), expectedConnectivity(first:last))
        if (inserted /= int(i - 1, id)) error stop 'cell insertion'
    end do

    call writer%New()
    call writer%SetFileName('mixed_topology.vtu')
    call writer%SetInputData(sourceGrid)
    if (writer%Write() /= 1) error stop 'fixture write'

    call reader%New()
    call reader%SetFileName('mixed_topology.vtu')
    call reader%Update(ok)
    if (.not. ok) error stop 'fixture read'
    call reader%GetOutput(loadedGrid)

    call GetPointsArray(loadedGrid, xyz)
    if (size(xyz, 1) /= 3 .or. size(xyz, 2) /= nPoints) &
        error stop 'geometry shape'
    do i = 1, nPoints
        if (abs(xyz(1, i) - real(i - 1, rp)) > 1.0e-8_rp) &
            error stop 'geometry values'
    end do
    print *, 'Verified: mixed VTU geometry (21 points)'

    call GetUnstructuredGridTopology(loadedGrid, offsets, connectivity, cellTypes)
    if (size(offsets) /= nCells + 1) error stop 'offset size'
    if (any(offsets /= expectedOffsets)) error stop 'offsets'
    print *, 'Verified: mixed VTU offsets'

    if (size(connectivity) /= nPoints) error stop 'connectivity size'
    if (any(connectivity /= expectedConnectivity)) error stop 'connectivity'
    print *, 'Verified: mixed VTU connectivity'

    if (size(cellTypes) /= nCells) error stop 'cell type size'
    if (any(cellTypes /= expectedTypes)) error stop 'cell types'
    print *, 'Verified: line, triangle, quad, tetra, hexa types'
    print *, 'Mixed VTU topology checks completed successfully.'

end program example_mixed_vtu_topology
