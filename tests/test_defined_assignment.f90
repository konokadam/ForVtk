program test_defined_assignment
    use vtk_precision_m, only: rp, id
    use vtkPoints_m, only: vtkPoints
    implicit none

    type(vtkPoints) :: source, copied, replacement
    real(rp) :: xyz(3)
    logical :: ok
    integer(id) :: element_id

    call source%New()
    element_id = source%InsertNextPoint([1.0_rp, 2.0_rp, 3.0_rp])
    if (element_id /= 0_id) error stop 11

    ! Defined assignment must acquire an independent VTK reference.
    copied = source
    call source%Delete()
    call copied%GetPoint(0_id, xyz, ok)
    if (.not. ok) error stop 12
    if (any(abs(xyz - [1.0_rp, 2.0_rp, 3.0_rp]) > 1.0e-12_rp)) error stop 13

    ! Self-assignment must not release the last reference.
    copied = copied
    if (copied%GetNumberOfPoints() /= 1_id) error stop 14

    ! Reassignment must release the previous reference safely.
    call replacement%New()
    element_id = replacement%InsertNextPoint([4.0_rp, 5.0_rp, 6.0_rp])
    if (element_id /= 0_id) error stop 15
    copied = replacement
    call replacement%Delete()
    call copied%GetPoint(0_id, xyz, ok)
    if (.not. ok) error stop 16
    if (any(abs(xyz - [4.0_rp, 5.0_rp, 6.0_rp]) > 1.0e-12_rp)) error stop 17
    call copied%Delete()

    print '(A)', 'DEFINED_ASSIGNMENT_PASS'
end program test_defined_assignment
