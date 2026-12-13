program test_surface_normals
    use vtk_precision_m, only: rp, id
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkPolyData_m, only: vtkPolyData
    use vtkPolyDataNormals_m, only: vtkPolyDataNormals
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkDataArray_m, only: vtkDataArray
    implicit none

    type(vtkXMLPolyDataReader) :: reader
    type(vtkPolyData) :: mesh, result
    type(vtkPolyDataNormals) :: normals
    type(vtkPointData) :: points
    type(vtkCellData) :: cells
    type(vtkDataArray) :: vectors
    character(4096) :: path
    logical :: ok

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read tilted patch'
    call reader%GetOutput(mesh)
    call reader%Delete()

    call normals%New()
    call normals%SetInputData(mesh)
    call mesh%Delete()
    call normals%SetSplitting(.false.)
    call normals%SetComputePointNormals(.true.)
    call normals%SetComputeCellNormals(.true.)
    call normals%Update()
    call normals%GetOutput(result)
    call normals%Delete()

    if (result%GetNumberOfPoints() /= 4_id) error stop 'Unexpected point count'
    if (result%GetNumberOfCells() /= 2_id) error stop 'Unexpected cell count'
    call result%GetPointData(points)
    call result%GetCellData(cells)
    call points%GetArray('Normals', vectors)
    call check_normals(vectors, 4_id)
    call vectors%Delete()
    call cells%GetArray('Normals', vectors)
    call check_normals(vectors, 2_id)
    call vectors%Delete()
    call cells%Delete()
    call points%Delete()
    call result%Delete()
    print *, 'NORMALS01_PASS points=4 cells=2 unit_normal=(0,-0.6,0.8)'

contains
    subroutine check_normals(array, count)
        type(vtkDataArray), intent(in) :: array
        integer(id), intent(in) :: count
        integer(id) :: i
        real(rp) :: value(3)
        ! Cross product of the two oriented edges is (0,-6,8).
        real(rp), parameter :: expected(3) = [0._rp, -0.6_rp, 0.8_rp]

        if (array%GetNumberOfComponents() /= 3) error stop 'Missing normal vector'
        if (array%GetNumberOfTuples() /= count) error stop 'Normal count'
        do i = 0_id, count - 1_id
            call array%GetTuple3(i, value)
            if (.not. all(abs(value - expected) < 1.e-6_rp)) error stop 'Normal direction'
            if (.not. (abs(norm2(value) - 1._rp) < 1.e-6_rp)) error stop 'Normal length'
        end do
    end subroutine
end program
