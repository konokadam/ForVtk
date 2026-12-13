program test_actor_mapper
    use vtkActor_m, only: vtkActor
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkPolyDataMapper_m, only: vtkPolyDataMapper
    use vtkProperty_m, only: vtkProperty
    use vtk_precision_m, only: rp
    implicit none

    type(vtkActor) :: actor
    type(vtkDataSetMapper) :: dataset
    type(vtkPolyDataMapper) :: polygon
    type(vtkProperty) :: style

    call actor%New()
    if (actor%ForVtkHasMapper()) error stop 'Unexpected initial mapper'
    call polygon%New()
    call actor%SetMapper(polygon)
    call polygon%Delete()
    if (.not. actor%ForVtkHasMapper()) error stop 'PolyData mapper not retained'

    call dataset%New()
    call actor%SetMapper(dataset)
    call dataset%Delete()
    if (.not. actor%ForVtkHasMapper()) error stop 'Dataset mapper not retained'

    call actor%GetProperty(style)
    call style%SetOpacity(0.375_rp)
    call actor%Delete()
    if (.not. (abs(style%GetOpacity() - 0.375_rp) < 1.e-6_rp)) error stop 'Property lifetime'
    call style%Delete()
    print *, 'ACTOR_MAPPER_PASS'
end program
