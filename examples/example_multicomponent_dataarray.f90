program example_multicomponent_dataarray
    use vtkDataArray_m, only: vtkDataArray
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtk_precision_m, only: rp, ip, id
    implicit none

    type(vtkDoubleArray) :: vectors
    type(vtkPointData) :: fields
    type(vtkDataArray) :: velocity
    real(rp) :: xyz(3), expected(3)
    integer(id) :: i
    integer(ip) :: j, array_index

    ! Build a named vector array using zero-based VTK tuple IDs.
    call vectors%New()
    call vectors%SetName('Velocity')
    call vectors%SetNumberOfComponents(3_ip)
    i = vectors%InsertNextTuple([1.0_rp, 2.0_rp, 3.0_rp])
    if (i /= 0_id) error stop 'Cannot insert first tuple'
    i = vectors%InsertNextTuple([-4.0_rp, 5.5_rp, 6.0_rp])
    if (i /= 1_id) error stop 'Cannot insert second tuple'

    ! Point data retains the array. The generic getter retains its own reference.
    call fields%New()
    array_index = fields%AddArray(vectors)
    if (array_index < 0_ip) error stop 'Cannot add Velocity'
    call vectors%Delete()
    call fields%GetArray('Velocity', velocity)
    call fields%Delete()

    ! Each tuple contains three vector components.
    if (velocity%GetNumberOfComponents() /= 3_ip) error stop 'Unexpected component count'
    if (velocity%GetNumberOfTuples() /= 2_id) error stop 'Unexpected tuple count'

    ! VTK tuple and component indices start at zero.
    do i = 0_id, 1_id
        call velocity%GetTuple3(i, xyz)
        if (i == 0_id) then
            expected = [1.0_rp, 2.0_rp, 3.0_rp]
        else
            expected = [-4.0_rp, 5.5_rp, 6.0_rp]
        end if

        if (.not. all(abs(xyz - expected) <= 1.0e-12_rp)) error stop 'Unexpected tuple values'
        do j = 0_ip, 2_ip
            if (.not. (abs(velocity%GetComponent(i, j) - expected(j + 1)) <= 1.0e-12_rp)) &
                error stop 'Unexpected component value'
        end do
        print *, 'Velocity tuple ', i, ': ', xyz
    end do

    call velocity%Delete()
    print '(a)', 'MULTICOMPONENT_PASS tuples=2 components=3'
end program example_multicomponent_dataarray
