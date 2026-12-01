program example_mixed_vtu_topology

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
    integer, parameter :: expectedTypes(nCells) = [3, 5, 9, 10, 12]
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
        if (inserted /= int(i, id)) error stop 'RC3-A5: point insertion'
    end do

    call sourceGrid%New()
    call sourceGrid%SetPoints(points)

    do i = 1, nCells
        first = int(expectedOffsets(i - 1)) + 1
        last = int(expectedOffsets(i))
        inserted = sourceGrid%InsertNextCell(expectedTypes(i), expectedConnectivity(first:last))
        if (inserted /= int(i - 1, id)) error stop 'RC3-A5: cell insertion'
    end do

    call writer%New()
    call writer%SetFileName('rc3a5_mixed_fixture.vtu')
    call writer%SetInputData(sourceGrid)
    if (writer%Write() /= 1) error stop 'RC3-A5: fixture write'

    call reader%New()
    call reader%SetFileName('rc3a5_mixed_fixture.vtu')
    call reader%Update(ok)
    if (.not. ok) error stop 'RC3-A5: fixture read'
    call reader%GetOutput(loadedGrid)

    call GetPointsArray(loadedGrid, xyz)
    if (size(xyz, 1) /= 3 .or. size(xyz, 2) /= nPoints) &
        error stop 'RC3-A5: geometry shape'
    do i = 1, nPoints
        if (abs(xyz(1, i) - real(i - 1, rp)) > 1.0e-8_rp) &
            error stop 'RC3-A5: geometry values'
    end do
    print *, 'PASS mixed VTU geometry (21 points)'

    call GetUnstructuredGridTopology(loadedGrid, offsets, connectivity, cellTypes)
    if (size(offsets) /= nCells + 1) error stop 'RC3-A5: offset size'
    if (any(offsets /= expectedOffsets)) error stop 'RC3-A5: offsets'
    print *, 'PASS mixed VTU offsets'

    if (size(connectivity) /= nPoints) error stop 'RC3-A5: connectivity size'
    if (any(connectivity /= expectedConnectivity)) error stop 'RC3-A5: connectivity'
    print *, 'PASS mixed VTU connectivity'

    if (size(cellTypes) /= nCells) error stop 'RC3-A5: cell type size'
    if (any(cellTypes /= expectedTypes)) error stop 'RC3-A5: cell types'
    print *, 'PASS line, triangle, quad, tetra, hexa types'
    print *, 'RC3-A5 MIXED VTU TOPOLOGY PASS (4/4)'

end program example_mixed_vtu_topology
