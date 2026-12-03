program test_threshold_basic
    use vtkThreshold_m
    use vtk_precision_m, only: rp
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none
    type(vtkThreshold) :: filter
    type(vtkUnstructuredGrid) :: grid, output

    call filter%New()
    if (filter%GetThresholdFunction() /= THRESHOLD_BETWEEN) error stop 1
    call filter%SetLowerThreshold(10._rp)
    call filter%SetUpperThreshold(20._rp)
    if (filter%GetLowerThreshold() /= 10._rp) error stop 2
    if (filter%GetUpperThreshold() /= 20._rp) error stop 3
    call filter%SetThresholdFunction(THRESHOLD_LOWER)
    if (filter%GetThresholdFunction() /= THRESHOLD_LOWER) error stop 4
    call filter%SetThresholdFunction(THRESHOLD_UPPER)
    if (filter%GetThresholdFunction() /= THRESHOLD_UPPER) error stop 5
    call filter%SetThresholdFunction(THRESHOLD_BETWEEN)
    call grid%New()
    call filter%SetInputData(grid)
    call filter%Update()
    call filter%GetOutput(output)
    call filter%Delete()
    if (output%GetNumberOfCells() /= 0) error stop 6
    call output%Delete()
    call grid%Delete()
    print *, 'TH02_BASIC_PASS'
end program
