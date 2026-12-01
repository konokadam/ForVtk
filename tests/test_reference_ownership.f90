program test_reference_ownership
    use iso_c_binding, only: c_double, c_long_long
    use vtkPoints_m, only: vtkPoints
    implicit none

    type(vtkPoints) :: first, second
    integer(c_long_long) :: point_id

    call first%New()
    point_id = first%InsertNextPoint([1.0_c_double, 2.0_c_double, 3.0_c_double])
    if (point_id /= 0_c_long_long) error stop 11

    call second%RetainReferenceFrom(first)
    call first%Delete()

    if (second%GetNumberOfPoints() /= 1_c_long_long) error stop 12
    call second%RetainReferenceFrom(second)
    if (second%GetNumberOfPoints() /= 1_c_long_long) error stop 13
    call second%Delete()
    call second%Delete()

    print '(A)', 'RC4_REFERENCE_OWNERSHIP_PASS'
end program test_reference_ownership
