program test_normals_traversal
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
    if (.not. ok) error stop 'Cannot read branched patch'
    call reader%GetOutput(input)
    call reader%Delete()

    call filter%New()
    call filter%SetInputData(input)
    call filter%SetSplitting(.false.)
    call filter%SetComputePointNormals(.false.)
    call filter%SetComputeCellNormals(.true.)

    ! Faces 0, 1 and 2 share edge (0,1). Only faces 0 and 3 share (1,2).
    call filter%AutoOrientNormalsOff()
    call filter%FlipNormalsOff()
    call filter%SetConsistency(.false.)
    call filter%SetNonManifoldTraversal(.false.)
    call check_output(.false., .false.)

    call filter%ConsistencyOn()
    call check_output(.true., .false.)
    call filter%NonManifoldTraversalOn()
    call check_output(.true., .true.)
    call filter%ConsistencyOff()
    call check_output(.false., .true.)
    call filter%SetConsistency(.true.)
    call filter%NonManifoldTraversalOff()
    call check_output(.true., .false.)
    call filter%SetNonManifoldTraversal(.true.)
    call check_output(.true., .true.)

    call filter%Delete()
    call input%Delete()
    print '(a)', 'NORMALS05_PASS faces=4 combinations=4 updates=6'

contains
    subroutine check_output(consistent, traverse)
        logical, intent(in) :: consistent, traverse
        type(vtkPolyData) :: output
        type(vtkCellData) :: cells
        type(vtkDataArray) :: vectors
        real(rp) :: expected(3,4), actual(3)
        integer(id) :: i
        logical :: reverse(4)

        if (filter%GetConsistency() .neqv. consistent) error stop 'Consistency state'
        if (filter%GetNonManifoldTraversal() .neqv. traverse) error stop 'Traversal state'
        call filter%Update()
        call filter%GetOutput(output)

        reverse = [.false., consistent .and. traverse, consistent .and. traverse, consistent]
        call check_winding(input, [.false., .false., .false., .false.])
        call check_winding(output, reverse)

        expected(:,1) = [0._rp, 0._rp, 1._rp]
        expected(:,2) = [0._rp, 0._rp, -1._rp]
        expected(:,3) = [0._rp, -1._rp, 0._rp]
        expected(:,4) = [0._rp, 0._rp, -1._rp]
        call output%GetCellData(cells)
        call cells%GetArray('Normals', vectors)
        if (vectors%GetNumberOfTuples() /= 4_id) error stop 'Normals count'
        if (vectors%GetNumberOfComponents() /= 3) error stop 'Normals shape'
        do i = 0_id, 3_id
            if (reverse(i+1)) expected(:,i+1) = -expected(:,i+1)
            call vectors%GetTuple3(i, actual)
            if (.not. all(abs(actual - expected(:,i+1)) < 1.e-6_rp)) error stop 'Normal direction'
        end do
        call vectors%Delete()
        call cells%Delete()
        call output%Delete()
    end subroutine

    subroutine check_winding(mesh, flipped)
        type(vtkPolyData), intent(in) :: mesh
        logical, intent(in) :: flipped(4)
        integer(id), parameter :: original(3,4) = reshape([0_id,1_id,2_id, 0_id,1_id,3_id, &
            0_id,1_id,4_id, 1_id,2_id,5_id], [3,4])
        integer(id), allocatable :: ids(:)
        integer(id) :: face(3), cell
        integer :: shift
        logical :: matched

        if (mesh%GetNumberOfPoints() /= 6_id .or. mesh%GetNumberOfCells() /= 4_id) error stop 'Mesh size'
        do cell = 0_id, 3_id
            call mesh%GetCellPointIds(cell, ids)
            if (size(ids) /= 3) error stop 'Triangle connectivity'
            face = original(:,cell+1)
            if (flipped(cell+1)) face = face(3:1:-1)
            ! Cyclic permutations preserve the orientation of a triangle.
            matched = .false.
            do shift = 0, 2
                if (all(ids == cshift(face, shift))) matched = .true.
            end do
            if (.not. matched) error stop 'Incorrect triangle winding'
        end do
    end subroutine

end program
