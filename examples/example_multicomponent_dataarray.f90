program example_multicomponent_dataarray
    use vtkDataArray_m, only: vtkDataArray
    use ForVtkVectorFixture_m, only: ForVtkMakeTestVelocityArray
    use vtk_precision_m, only: rp, ip
    implicit none

    type(vtkDataArray) :: velocity
    real(rp) :: xyz(3), expected(3)
    integer(ip) :: i, j

    call ForVtkMakeTestVelocityArray(velocity)

    ! Each tuple contains three vector components.
    if (velocity%GetNumberOfComponents() /= 3_ip) error stop 'Unexpected component count'
    if (velocity%GetNumberOfTuples() /= 2) error stop 'Unexpected tuple count'

    ! VTK tuple and component indices start at zero.
    do i = 0_ip, 1_ip
        call velocity%GetTuple3(i, xyz)
        if (i == 0_ip) then
            expected = [1.0_rp, 2.0_rp, 3.0_rp]
        else
            expected = [-4.0_rp, 5.5_rp, 6.0_rp]
        end if

        if (any(abs(xyz - expected) > 1.0e-12_rp)) error stop 'Unexpected tuple values'
        do j = 0_ip, 2_ip
            if (abs(velocity%GetComponent(i, j) - expected(j + 1)) > 1.0e-12_rp) &
                error stop 'Unexpected component value'
        end do
        print *, 'Velocity tuple ', i, ': ', xyz
    end do

    call velocity%Delete()
end program example_multicomponent_dataarray
