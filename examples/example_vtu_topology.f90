program example_vtu_topology

    use vtk_precision_m, only: rp, id
    use vtkDataExtraction_m, only: GetPointsArray, GetScalarArray, GetValuesArray, &
        GetUnstructuredGridTopology
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkDataArray_m, only: vtkDataArray
    use vtkXMLUnstructuredGridWriter_m, only: vtkXMLUnstructuredGridWriter
    use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader

    implicit none

    character(*), parameter :: fileName = 'rc3a4_fixture.vtu'

    type(vtkPoints) :: sourcePoints
    type(vtkUnstructuredGrid) :: sourceGrid, loadedGrid
    type(vtkDoubleArray) :: sourceTemperature, sourceVelocity, sourcePressure
    type(vtkPointData) :: sourcePointData, loadedPointData
    type(vtkCellData) :: sourceCellData, loadedCellData
    type(vtkDataArray) :: temperatureArray, velocityArray, pressureArray
    type(vtkXMLUnstructuredGridWriter) :: writer
    type(vtkXMLUnstructuredGridReader) :: reader

    real(rp), allocatable :: coordinates(:,:), temperature(:), velocity(:,:), pressure(:)
    integer(id), allocatable :: offsets(:), connectivity(:)
    integer, allocatable :: cellTypes(:)
    integer(id) :: index
    integer :: arrayIndex
    logical :: ok

    ! Create an independent VTU fixture using the public Fortran API.
    call sourcePoints%New()

    index = sourcePoints%InsertNextPoint([0.0_rp, 0.0_rp, 0.0_rp])
    if (index /= 0_id) error stop 'RC3-A4: first point'

    index = sourcePoints%InsertNextPoint([1.0_rp, 0.0_rp, 0.0_rp])
    if (index /= 1_id) error stop 'RC3-A4: second point'

    index = sourcePoints%InsertNextPoint([0.0_rp, 1.0_rp, 0.0_rp])
    if (index /= 2_id) error stop 'RC3-A4: third point'

    call sourceGrid%New()
    call sourceGrid%SetPoints(sourcePoints)

    index = sourceGrid%ForVtkInsertNextTriangle(0_id, 1_id, 2_id)
    if (index /= 0_id) error stop 'RC3-A4: triangle'

    call sourceTemperature%New()
    call sourceTemperature%SetName('Temperature')
    call sourceTemperature%SetNumberOfComponents(1)

    index = sourceTemperature%InsertNextTuple([100.0_rp])
    index = sourceTemperature%InsertNextTuple([200.0_rp])
    index = sourceTemperature%InsertNextTuple([300.0_rp])

    call sourceVelocity%New()
    call sourceVelocity%SetName('Velocity')
    call sourceVelocity%SetNumberOfComponents(3)

    index = sourceVelocity%InsertNextTuple([1.0_rp, 2.0_rp, 3.0_rp])
    index = sourceVelocity%InsertNextTuple([4.0_rp, 5.0_rp, 6.0_rp])
    index = sourceVelocity%InsertNextTuple([7.0_rp, 8.0_rp, 9.0_rp])

    call sourcePressure%New()
    call sourcePressure%SetName('Pressure')
    call sourcePressure%SetNumberOfComponents(1)
    index = sourcePressure%InsertNextTuple([1500.0_rp])

    call sourcePointData%New()
    call sourcePointData%SetScalars(sourceTemperature, ok)
    if (.not. ok) error stop 'RC3-A4: point scalars'

    arrayIndex = sourcePointData%AddArray(sourceVelocity)
    if (arrayIndex < 0) error stop 'RC3-A4: velocity array'

    call sourceCellData%New()
    call sourceCellData%SetScalars(sourcePressure, ok)
    if (.not. ok) error stop 'RC3-A4: cell scalars'

    call sourceGrid%ForVtkCopyPointData(sourcePointData)
    call sourceGrid%ForVtkCopyCellData(sourceCellData)

    call writer%New()
    call writer%SetFileName(fileName)
    call writer%SetInputData(sourceGrid)
    if (writer%Write() /= 1) error stop 'RC3-A4: write fixture'

    ! Read the file back; extract ordinary Fortran arrays.
    call reader%New()
    call reader%SetFileName(fileName)
    call reader%Update(ok)
    if (.not. ok) error stop 'RC3-A4: read fixture'

    call reader%GetOutput(loadedGrid)
    call GetPointsArray(loadedGrid, coordinates)

    if (size(coordinates, 1) /= 3 .or. size(coordinates, 2) /= 3) &
        error stop 'RC3-A4: coordinates shape'

    if (any(abs(coordinates(:, 2) - [1.0_rp, 0.0_rp, 0.0_rp]) > 1.0e-6_rp)) &
        error stop 'RC3-A4: coordinates values'

    print *, 'PASS VTU geometry extraction into real(rp) array'

    call GetUnstructuredGridTopology(loadedGrid, offsets, connectivity, cellTypes)
    if (any(offsets /= [0_id, 3_id])) error stop 'RC3-A4: offsets'
    if (any(connectivity /= [0_id, 1_id, 2_id])) error stop 'RC3-A4: connectivity'
    if (any(cellTypes /= [5])) error stop 'RC3-A4: cell type'
    print *, 'PASS VTU topology extraction (triangle)'


    call loadedGrid%GetPointData(loadedPointData)
    call loadedGrid%GetCellData(loadedCellData)

    call loadedPointData%GetArray('Temperature', temperatureArray)
    call loadedPointData%GetArray('Velocity', velocityArray)
    call loadedCellData%GetArray('Pressure', pressureArray)

    call GetScalarArray(temperatureArray, temperature)
    call GetValuesArray(velocityArray, velocity)
    call GetScalarArray(pressureArray, pressure)

    if (size(temperature) /= 3 .or. size(pressure) /= 1) &
        error stop 'RC3-A4: scalar shapes'

    if (any(abs(temperature - [100.0_rp, 200.0_rp, 300.0_rp]) > 1.0e-6_rp)) &
        error stop 'RC3-A4: temperature values'

    if (abs(pressure(1) - 1500.0_rp) > 1.0e-6_rp) &
        error stop 'RC3-A4: pressure value'

    print *, 'PASS VTU PointData/CellData scalar extraction'

    if (size(velocity, 1) /= 3 .or. size(velocity, 2) /= 3) &
        error stop 'RC3-A4: velocity shape'

    if (any(abs(velocity(:, 3) - [7.0_rp, 8.0_rp, 9.0_rp]) > 1.0e-6_rp)) &
        error stop 'RC3-A4: velocity values'

    print *, 'PASS VTU vector extraction into real(rp) matrix'
    print *, 'RC3-A4 VTU TOPOLOGY PASS (4/4)'

end program example_vtu_topology
