program test_auto_orient_normals
    use vtk_precision_m, only: rp, id
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkPolyData_m, only: vtkPolyData
    use vtkPolyDataNormals_m, only: vtkPolyDataNormals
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
    if (.not. ok) error stop 'Cannot read closed tetrahedron'
    call reader%GetOutput(input)
    call reader%Delete()

    call filter%New()
    call filter%SetInputData(input)
    call filter%SetSplitting(.false.)
    call filter%SetComputePointNormals(.false.)
    call filter%SetComputeCellNormals(.true.)
    ! The closed manifold has all four triangles initially facing inward.
    call filter%FlipNormalsOff()
    call filter%SetAutoOrientNormals(.false.)
    call check_output(.false., .false.)

    call filter%AutoOrientNormalsOn()
    call check_output(.true., .true.)
    call filter%FlipNormalsOn()
    call check_output(.true., .false.)

    call filter%FlipNormalsOff()
    call filter%AutoOrientNormalsOff()
    call check_output(.false., .false.)
    call filter%SetAutoOrientNormals(.true.)
    call check_output(.true., .true.)

    call filter%Delete()
    call input%Delete()
    print '(a)', 'NORMALS04_PASS faces=4 updates=5 outward=1 flip=1 input_preserved=1'

contains
    subroutine check_output(automatic, outward)
        logical, intent(in) :: automatic, outward
        type(vtkPolyData) :: output
        type(vtkCellData) :: cells
        type(vtkDataArray) :: vectors
        real(rp) :: expected(3,4), actual(3)
        integer(id) :: i

        if (filter%GetAutoOrientNormals() .neqv. automatic) error stop 'AutoOrientNormals state'
        call filter%Update()
        call filter%GetOutput(output)
        call check_winding(input, .false.)
        call check_winding(output, outward)

        expected(:,1) = [0._rp, 0._rp, -1._rp]
        expected(:,2) = [0._rp, -1._rp, 0._rp]
        expected(:,3) = [-1._rp, 0._rp, 0._rp]
        expected(:,4) = 1._rp / sqrt(3._rp)
        if (.not. outward) expected = -expected

        call output%GetCellData(cells)
        call cells%GetArray('Normals', vectors)
        if (vectors%GetNumberOfTuples() /= 4_id) error stop 'Normals count'
        if (vectors%GetNumberOfComponents() /= 3) error stop 'Normals shape'
        do i = 0_id, 3_id
            call vectors%GetTuple3(i, actual)
            if (.not. all(abs(actual - expected(:,i+1)) < 1.e-6_rp)) error stop 'Normal direction'
        end do
        call vectors%Delete()
        call cells%Delete()
        call output%Delete()
    end subroutine

    subroutine check_winding(mesh, flipped)
        type(vtkPolyData), intent(in) :: mesh
        logical, intent(in) :: flipped
        integer(id), parameter :: original(3,4) = reshape([0_id,1_id,2_id, 0_id,3_id,1_id, &
            0_id,2_id,3_id, 1_id,3_id,2_id], [3,4])
        integer(id), allocatable :: ids(:)
        integer(id) :: face(3), cell
        integer :: shift
        logical :: matched

        if (mesh%GetNumberOfPoints() /= 4_id .or. mesh%GetNumberOfCells() /= 4_id) error stop 'Mesh size'
        do cell = 0_id, 3_id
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

end program
