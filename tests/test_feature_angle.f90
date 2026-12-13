program test_feature_angle
    use vtk_precision_m, only: rp, id
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkPolyData_m, only: vtkPolyData
    use vtkPolyDataNormals_m, only: vtkPolyDataNormals
    use vtkPointData_m, only: vtkPointData
    use vtkDataArray_m, only: vtkDataArray
    implicit none

    type(vtkXMLPolyDataReader) :: reader
    type(vtkPolyData) :: mesh
    character(4096) :: path
    logical :: ok

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read folded patch'
    call reader%GetOutput(mesh)
    call reader%Delete()

    call check_edge(120._rp, .true., 4_id)
    call check_edge(30._rp, .true., 6_id)
    call check_edge(30._rp, .false., 4_id)
    if (mesh%GetNumberOfPoints() /= 4_id) error stop 'Input mesh changed'
    call mesh%Delete()
    print *, 'NORMALS02_PASS smooth=4 split=6 disabled=4'

contains
    subroutine check_edge(angle, splitting, expected_count)
        real(rp), intent(in) :: angle
        logical, intent(in) :: splitting
        integer(id), intent(in) :: expected_count
        type(vtkPolyDataNormals) :: filter
        type(vtkPolyData) :: output
        type(vtkPointData) :: fields
        type(vtkDataArray) :: normals
        integer(id), allocatable :: first(:), second(:)
        integer :: shared, i
        real(rp), parameter :: z(3) = [0._rp, 0._rp, 1._rp]
        real(rp), parameter :: y(3) = [0._rp, 1._rp, 0._rp]

        call filter%New()
        call filter%SetInputData(mesh)
        call filter%SetComputePointNormals(.true.)
        call filter%SetSplitting(splitting)
        call filter%SetFeatureAngle(angle)
        if (.not. (abs(filter%GetFeatureAngle() - angle) < 1.e-6_rp)) error stop 'Feature angle'
        call filter%Update()
        call filter%GetOutput(output)
        call filter%Delete()

        if (output%GetNumberOfPoints() /= expected_count) error stop 'Point count'
        if (output%GetNumberOfCells() /= 2_id) error stop 'Triangle count'
        call output%GetCellPointIds(0_id, first)
        call output%GetCellPointIds(1_id, second)
        if (size(first) /= 3 .or. size(second) /= 3) error stop 'Connectivity'
        call output%GetPointData(fields)
        call fields%GetArray('Normals', normals)
        if (normals%GetNumberOfTuples() /= expected_count) error stop 'Normals count'
        if (normals%GetNumberOfComponents() /= 3) error stop 'Normals shape'

        ! Splitting can renumber points. Compare the two faces by connectivity.
        shared = 0
        do i = 1, 3
            if (any(first(i) == second)) shared = shared + 1
            call check_corner(normals, first(i), second, z)
            call check_corner(normals, second(i), first, y)
        end do
        if (shared /= 6_id - expected_count) error stop 'Shared edge point count'
        call normals%Delete()
        call fields%Delete()
        call output%Delete()
    end subroutine

    subroutine check_corner(normals, index, other, face)
        type(vtkDataArray), intent(in) :: normals
        integer(id), intent(in) :: index, other(:)
        real(rp), intent(in) :: face(3)
        real(rp) :: actual(3), expected(3)

        if (index < 0_id .or. index >= normals%GetNumberOfTuples()) error stop 'Invalid corner'
        expected = face
        if (any(index == other)) expected = [0._rp, 1._rp, 1._rp] / sqrt(2._rp)
        call normals%GetTuple3(index, actual)
        if (.not. all(abs(actual - expected) < 1.e-6_rp)) error stop 'Wrong corner normal'
    end subroutine
end program
