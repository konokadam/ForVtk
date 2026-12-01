program test_getter_ownership
    use iso_c_binding, only: c_double, c_long_long
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none

    type(vtkPoints) :: original, extracted, retained
    type(vtkUnstructuredGrid) :: grid
    real(c_double) :: xyz(3)
    integer(c_long_long) :: point_id
    logical :: ok

    call original%New()
    point_id = original%InsertNextPoint([2.0_c_double, 4.0_c_double, 6.0_c_double])
    if (point_id /= 0_c_long_long) error stop 11

    call grid%New()
    call grid%SetPoints(original)
    call grid%GetPoints(extracted)
    if (extracted%GetNumberOfPoints() /= 1_c_long_long) error stop 12

    ! The C++ GetPoints bridge returns a deep copy, independently owned.
    call original%Delete()
    call grid%Delete()
    call extracted%GetPoint(0_c_long_long, xyz, ok)
    if (.not. ok) error stop 13
    if (any(abs(xyz - [2.0_c_double, 4.0_c_double, 6.0_c_double]) > 1.0e-12_c_double)) error stop 14

    ! Explicitly retain the returned object, then destroy its first wrapper.
    call retained%RetainReferenceFrom(extracted)
    call extracted%Delete()
    if (retained%GetNumberOfPoints() /= 1_c_long_long) error stop 15
    call retained%Delete()

    print '(A)', 'RC4_GETTER_OWNERSHIP_PASS'
end program test_getter_ownership
