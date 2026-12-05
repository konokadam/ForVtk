program test_cutter_basic
    use vtkCutter_m, only: vtkCutter
    use vtkPlane_m, only: vtkPlane
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPolyData_m, only: vtkPolyData
    use vtkPoints_m, only: vtkPoints
    use vtk_precision_m, only: rp, ip, id
    implicit none

    type(vtkCutter) :: cutter
    type(vtkPlane) :: plane
    type(vtkUnstructuredGrid) :: grid
    type(vtkPolyData) :: output
    type(vtkPoints) :: points, result_points
    integer(id) :: k, i, base
    integer :: j
    real(rp) :: x(3), y
    logical :: ok, found(2)

    call grid%New()
    call points%New()
    do j = 0, 1
        y = 2.0_rp*j
        k = points%InsertNextPoint([-1.0_rp,y,0.0_rp])
        k = points%InsertNextPoint([1.0_rp,y,0.0_rp])
        k = points%InsertNextPoint([1.0_rp,y+1.0_rp,0.0_rp])
    end do
    call grid%SetPoints(points)
    do j = 0, 1
        base = int(3*j,id)
        k = grid%ForVtkInsertNextTriangle(base,base+1_id,base+2_id)
        if (k < 0_id) error stop 'insert triangle'
    end do

    call plane%New()
    call plane%SetOrigin([0.0_rp,0.0_rp,0.0_rp])
    call plane%SetNormal([1.0_rp,0.0_rp,0.0_rp])
    call cutter%New()
    call cutter%SetInputData(grid)
    call cutter%SetCutFunction(plane)
    call plane%Delete()
    call grid%Delete()
    call points%Delete()

    call cutter%SetNumberOfContours(2_ip)
    call cutter%SetValue(0_ip,-0.5_rp)
    call cutter%SetValue(1_ip,0.5_rp)
    if (cutter%GetNumberOfContours() /= 2_id) error stop 'count'
    if (cutter%GetValue(0_ip) /= -0.5_rp) error stop 'value 0'
    if (cutter%GetValue(1_ip) /= 0.5_rp) error stop 'value 1'
    call cutter%Update()
    call cutter%GetOutput(output)
    call cutter%GetOutput(output)
    call cutter%Delete()

    if (output%GetNumberOfCells() /= 4_id) error stop 'cell count'
    call output%GetPoints(result_points)
    found = .false.
    do i = 0_id, output%GetNumberOfPoints()-1_id
        call result_points%GetPoint(i,x,ok)
        if (.not. ok) error stop 'point'
        if (abs(x(1)+0.5_rp) < 1.e-6_rp) then
            found(1) = .true.
        else if (abs(x(1)-0.5_rp) < 1.e-6_rp) then
            found(2) = .true.
        else
            error stop 'wrong section'
        end if
    end do
    if (.not. all(found)) error stop 'missing section'
    call result_points%Delete()
    call output%Delete()
    print *, 'SLICE02_CUTTER_BASIC_PASS'
end program test_cutter_basic
