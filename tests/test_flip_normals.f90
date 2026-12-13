program test_flip_normals
    use vtk_precision_m, only: rp, id
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkPolyData_m, only: vtkPolyData
    use vtkPolyDataNormals_m, only: vtkPolyDataNormals
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkDataArray_m, only: vtkDataArray
    implicit none

    type(vtkXMLPolyDataReader) :: reader
    type(vtkPolyData) :: input
    type(vtkPolyDataNormals) :: filter
    character(4096) :: path
    logical :: ok

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read tilted patch'
    call reader%GetOutput(input)
    call reader%Delete()

    call filter%New()
    call filter%SetInputData(input)
    call filter%SetSplitting(.false.)
    call filter%SetComputePointNormals(.true.)
    call filter%SetComputeCellNormals(.true.)
    call filter%SetFlipNormals(.false.)
    call check_output(.false.)
    call filter%FlipNormalsOn()
    call check_output(.true.)
    call filter%FlipNormalsOff()
    call check_output(.false.)
    call filter%SetFlipNormals(.true.)
    call check_output(.true.)
    call filter%Delete()
    call input%Delete()
    print *, 'NORMALS03_PASS updates=4 points=4 cells=2 winding=verified'

contains
    subroutine check_output(flipped)
        logical, intent(in) :: flipped
        type(vtkPolyData) :: output
        type(vtkPointData) :: points
        type(vtkCellData) :: cells
        type(vtkDataArray) :: vectors
        real(rp) :: expected(3)

        if (filter%GetFlipNormals() .neqv. flipped) error stop 'Flip state'
        call filter%Update()
        call filter%GetOutput(output)
        call check_winding(input, .false.)
        call check_winding(output, flipped)
        expected = [0._rp, -0.6_rp, 0.8_rp]
        if (flipped) expected = -expected
        call output%GetPointData(points)
        call points%GetArray('Normals', vectors)
        call check_vectors(vectors, 4_id, expected)
        call vectors%Delete()
        call output%GetCellData(cells)
        call cells%GetArray('Normals', vectors)
        call check_vectors(vectors, 2_id, expected)
        call vectors%Delete()
        call cells%Delete()
        call points%Delete()
        call output%Delete()
    end subroutine

    subroutine check_winding(mesh, flipped)
        type(vtkPolyData), intent(in) :: mesh
        logical, intent(in) :: flipped
        integer(id), parameter :: original(3,2) = reshape([0_id,1_id,2_id, 0_id,2_id,3_id], [3,2])
        integer(id), allocatable :: ids(:)
        integer(id) :: face(3), cell
        integer :: shift
        logical :: matched

        if (mesh%GetNumberOfPoints() /= 4_id .or. mesh%GetNumberOfCells() /= 2_id) error stop 'Mesh size'
        do cell = 0_id, 1_id
            call mesh%GetCellPointIds(cell, ids)
            if (size(ids) /= 3) error stop 'Triangle connectivity'
            face = original(:,cell+1)
            if (flipped) face = face(3:1:-1)
            ! Cyclic permutations preserve the orientation of a triangle.
            matched = .false.
            do shift = 0, 2
                if (all(ids == cshift(face, shift))) matched = .true.
            end do
            if (.not. matched) error stop 'Incorrect triangle winding'
        end do
    end subroutine

    subroutine check_vectors(array, count, expected)
        type(vtkDataArray), intent(in) :: array
        integer(id), intent(in) :: count
        real(rp), intent(in) :: expected(3)
        integer(id) :: i
        real(rp) :: actual(3)

        if (array%GetNumberOfTuples() /= count) error stop 'Normals count'
        if (array%GetNumberOfComponents() /= 3) error stop 'Normals shape'
        do i = 0_id, count - 1_id
            call array%GetTuple3(i, actual)
            if (.not. all(abs(actual - expected) < 1.e-6_rp)) error stop 'Normal direction'
        end do
    end subroutine
end program
