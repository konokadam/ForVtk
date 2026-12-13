program example_probe_profile
    use vtk_precision_m, only: rp, ip, id
    use vtkXMLUnstructuredGridReader_m
    use vtkUnstructuredGrid_m
    use vtkPoints_m
    use vtkPolyData_m
    use vtkProbeFilter_m
    use vtkPointData_m
    use vtkDataArray_m
    implicit none

    integer, parameter :: samples = 11
    real(rp) :: xyz(3,samples), temperature(samples), distance(samples)
    logical :: valid(samples), ok
    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkUnstructuredGrid) :: grid
    type(vtkPolyData) :: locations, result_mesh
    type(vtkProbeFilter) :: probe
    character(4096) :: input, output
    integer :: i

    if (command_argument_count() /= 2) error stop 'Usage: example_probe_profile input.vtu output.csv'
    call get_command_argument(1, input)
    call get_command_argument(2, output)
    call reader%New()
    call reader%SetFileName(trim(input))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read VTU'
    call reader%GetOutput(grid)

    call make_locations()
    call probe%New()
    call probe%SetSourceData(grid)
    call probe%SetInputData(locations)
    call probe%Update()
    call probe%GetOutput(result_mesh)
    call copy_profile()
    call result_mesh%Delete()
    call probe%Delete()
    call locations%Delete()
    call grid%Delete()
    call reader%Delete()

    do i = 1, samples
        distance(i) = norm2(xyz(:,i) - xyz(:,1))
    end do
    call write_csv()
contains
    subroutine make_locations()
        type(vtkPoints) :: points
        integer :: k
        real(rp) :: x

        ! Sample an oblique line that starts and ends outside the two-cell mesh.
        call points%New()
        do k = 1, samples
            x = real(k-2,rp)/4._rp
            xyz(:,k) = [x, x/4._rp, x/4._rp]
            if (points%InsertNextPoint(xyz(:,k)) /= int(k-1,id)) error stop 'Point insertion failed'
        end do
        call locations%New()
        call locations%SetPoints(points)
        call points%Delete()
    end subroutine

    subroutine copy_profile()
        type(vtkPointData) :: fields
        type(vtkDataArray) :: values, mask
        integer :: k

        call result_mesh%GetPointData(fields)
        call fields%GetArray('Temperature', values)
        call fields%GetArray('vtkValidPointMask', mask)
        if (values%GetNumberOfTuples() /= samples .or. mask%GetNumberOfTuples() /= samples) &
            error stop 'Missing or incomplete probe arrays'
        if (values%GetNumberOfComponents() /= 1 .or. mask%GetNumberOfComponents() /= 1) &
            error stop 'Expected scalar arrays'
        do k = 1, samples
            valid(k) = mask%GetComponent(int(k-1,id),0_ip) /= 0._rp
            temperature(k) = values%GetComponent(int(k-1,id),0_ip)
        end do
        call mask%Delete()
        call values%Delete()
        call fields%Delete()
    end subroutine

    subroutine write_csv()
        integer :: unit, k

        open(newunit=unit, file=trim(output), status='replace', action='write', decimal='point')
        write(unit,'(a)') 'distance,x,y,z,temperature,valid'
        do k = 1, samples
            write(unit,'(4(es24.16e3,","))',advance='no') distance(k), xyz(:,k)
            if (valid(k)) then
                write(unit,'(es24.16e3,",1")') temperature(k)
            else
                ! An empty field distinguishes an exterior sample from a physical zero.
                write(unit,'(a)') ',0'
            end if
        end do
        close(unit)
    end subroutine
end program
