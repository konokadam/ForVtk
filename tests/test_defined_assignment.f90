program test_defined_assignment
    use iso_c_binding, only: c_double, c_long_long
    use vtkPoints_m, only: vtkPoints
    implicit none

    type(vtkPoints) :: source, copied, replacement
    real(c_double) :: xyz(3)
    logical :: ok
    integer(c_long_long) :: id

    call source%New()
    id = source%InsertNextPoint([1.0_c_double, 2.0_c_double, 3.0_c_double])
    if (id /= 0_c_long_long) error stop 11

    ! Defined assignment must acquire an independent VTK reference.
    copied = source
    call source%Delete()
    call copied%GetPoint(0_c_long_long, xyz, ok)
    if (.not. ok) error stop 12
    if (any(abs(xyz - [1.0_c_double, 2.0_c_double, 3.0_c_double]) > 1.0e-12_c_double)) error stop 13

    ! Self-assignment must not release the last reference.
    copied = copied
    if (copied%GetNumberOfPoints() /= 1_c_long_long) error stop 14

    ! Reassignment must release the previous reference safely.
    call replacement%New()
    id = replacement%InsertNextPoint([4.0_c_double, 5.0_c_double, 6.0_c_double])
    if (id /= 0_c_long_long) error stop 15
    copied = replacement
    call replacement%Delete()
    call copied%GetPoint(0_c_long_long, xyz, ok)
    if (.not. ok) error stop 16
    if (any(abs(xyz - [4.0_c_double, 5.0_c_double, 6.0_c_double]) > 1.0e-12_c_double)) error stop 17
    call copied%Delete()

    print '(A)', 'RC4_DEFINED_ASSIGNMENT_PASS'
end program test_defined_assignment
