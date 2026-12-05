program test_cutter_options
    use vtkCutter_m
    use vtk_precision_m, only: rp, ip, id
    implicit none
    type(vtkCutter) :: cutter
    real(rp), allocatable :: values(:)

    call cutter%New()
    if (.not. cutter%GetGenerateTriangles()) error stop 'default triangles'
    if (cutter%GetGenerateCutScalars()) error stop 'default scalars'
    call cutter%GenerateTrianglesOff()
    if (cutter%GetGenerateTriangles()) error stop 'triangles off'
    call cutter%GenerateTrianglesOn()
    if (.not. cutter%GetGenerateTriangles()) error stop 'triangles on'
    call cutter%GenerateCutScalarsOn()
    if (.not. cutter%GetGenerateCutScalars()) error stop 'scalars on'
    call cutter%GenerateCutScalarsOff()
    if (cutter%GetGenerateCutScalars()) error stop 'scalars off'
    call cutter%SetSortByToSortByCell()
    if (cutter%GetSortBy() /= VTK_SORT_BY_CELL) error stop 'sort cell'
    if (cutter%GetSortByAsString() /= 'SortByCell') error stop 'sort string'
    call cutter%SetSortByToSortByValue()
    if (cutter%GetSortBy() /= VTK_SORT_BY_VALUE) error stop 'sort value'
    call cutter%SetOutputPointsPrecision(DOUBLE_PRECISION)
    if (cutter%GetOutputPointsPrecision() /= DOUBLE_PRECISION) error stop 'double precision'
    call cutter%SetOutputPointsPrecision(SINGLE_PRECISION)
    if (cutter%GetOutputPointsPrecision() /= SINGLE_PRECISION) error stop 'single precision'
    call cutter%SetOutputPointsPrecision(DEFAULT_PRECISION)
    if (cutter%GetOutputPointsPrecision() /= DEFAULT_PRECISION) error stop 'default precision'
    call cutter%GenerateValues(3_ip, -1.0_rp, 1.0_rp)
    call cutter%GetValues(values)
    if (size(values) /= 3) error stop 'size'
    if (any(abs(values - [-1.0_rp,0.0_rp,1.0_rp]) > 1.e-6_rp)) error stop 'values'
    call cutter%GenerateValues(2_ip, [2.0_rp,4.0_rp])
    call cutter%GetValues(values)
    if (size(values) /= 2) error stop 'range size'
    if (any(abs(values - [2.0_rp,4.0_rp]) > 1.e-6_rp)) error stop 'range values'
    call cutter%SetNumberOfContours(0_ip)
    call cutter%GetValues(values)
    if (size(values) /= 0) error stop 'empty values'
    call cutter%Delete()
    print *, 'SLICE03_CUTTER_OPTIONS_PASS'
end program test_cutter_options
