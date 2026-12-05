program test_reference_ownership
    use vtk_precision_m, only: rp, id
    use vtkPoints_m, only: vtkPoints
    implicit none

    type(vtkPoints) :: first, second
    integer(id) :: point_id

    call first%New()
    point_id = first%InsertNextPoint([1.0_rp, 2.0_rp, 3.0_rp])
    if (point_id /= 0_id) error stop 11

    call second%RetainReferenceFrom(first)
    call first%Delete()

    if (second%GetNumberOfPoints() /= 1_id) error stop 12
    call second%RetainReferenceFrom(second)
    if (second%GetNumberOfPoints() /= 1_id) error stop 13
    call second%Delete()
    call second%Delete()

    print '(A)', 'REFERENCE_OWNERSHIP_PASS'
end program test_reference_ownership
