program example_warp_vector
    use vtk_precision_m, only: rp, ip, id
    use vtkXMLUnstructuredGridReader_m
    use vtkXMLUnstructuredGridWriter_m
    use vtkWarpVector_m
    use vtkUnstructuredGrid_m
    use vtkPointData_m
    use vtkDataArray_m
    use vtkDataObject_m, only: FIELD_ASSOCIATION_POINTS
    use vtkPoints_m
    implicit none

    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkXMLUnstructuredGridWriter) :: writer
    type(vtkUnstructuredGrid) :: original, deformed
    type(vtkWarpVector) :: warp
    type(vtkPointData) :: fields
    type(vtkDataArray) :: displacement
    character(4096) :: input, output, mode
    logical :: ok
    real(rp), parameter :: scale = 2._rp

    if (command_argument_count()<2) error stop 'Usage: example_warp_vector input.vtu output.vtu [--check]'
    call get_command_argument(1,input)
    call get_command_argument(2,output)
    call get_command_argument(3,mode)
    call reader%New()
    call reader%SetFileName(trim(input))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read VTU'
    call reader%GetOutput(original)
    call original%GetPointData(fields)
    call fields%GetArray('Displacement',displacement)
    if (displacement%GetNumberOfComponents()/=3 .or. &
        displacement%GetNumberOfTuples()/=original%GetNumberOfPoints()) error stop 'Expected nodal displacement vectors'

    call warp%New()
    call warp%SetInputData(original)
    call warp%SetInputArrayToProcess(0_ip,0_ip,0_ip,FIELD_ASSOCIATION_POINTS,'Displacement')
    call warp%SetScaleFactor(scale)
    call warp%Update()
    call warp%GetOutput(deformed)
    call warp%Delete()
    call writer%New()
    call writer%SetFileName(trim(output))
    call writer%SetInputData(deformed)
    if (writer%Write()/=1) error stop 'Cannot write deformed VTU'
    call writer%Delete()

    if (trim(mode)=='--check') then
        call reader%SetFileName(trim(output))
        call reader%Update(ok)
        if (.not. ok) error stop 'Cannot reopen deformed VTU'
        call reader%GetOutput(deformed)
        call verify_fixture()
    end if
    call deformed%Delete()
    call displacement%Delete()
    call fields%Delete()
    call original%Delete()
    call reader%Delete()
contains
    subroutine verify_fixture()
        type(vtkPoints) :: points
        integer(id) :: i
        real(rp) :: x,y,z,expected(3),actual(3)

        if (deformed%GetNumberOfPoints()/=12 .or. deformed%GetNumberOfCells()/=2) error stop 'Wrong mesh size'
        call deformed%GetPoints(points)
        do i=0_id,11_id
            ! Coordinates in the original two-cell mesh are ordered x-fastest.
            x=real(mod(i,3_id),rp)
            y=real(mod(i/3_id,2_id),rp)
            z=real(i/6_id,rp)
            expected=[x,y,z]+scale*[0.125_rp*x,-0.25_rp*x*y,0.25_rp*x*x]
            call points%GetPoint(i,actual,ok)
            if (.not. ok .or. .not. all(abs(actual-expected)<1.e-6_rp)) error stop 'Wrong deformed coordinate'
        end do
        call points%Delete()
        print '(a)', 'WARP01_PASS points=12 cells=2 scale=2'
    end subroutine
end program
