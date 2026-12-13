program example_probe_history
    use vtk_precision_m, only: rp, id, ip
    use ForVtkPVDCollection_m, only: ForVtkPVDRead, ForVtkPVDEntry
    use vtkXMLUnstructuredGridReader_m
    use vtkUnstructuredGrid_m
    use vtkPolyData_m
    use vtkProbeFilter_m
    use vtkPoints_m
    use vtkPointData_m
    use vtkDataArray_m
    implicit none

    type(ForVtkPVDEntry), allocatable :: entries(:)
    type(vtkPoints) :: points
    type(vtkPolyData) :: location
    type(vtkProbeFilter) :: probe
    real(rp), allocatable :: values(:)
    logical, allocatable :: valid(:)
    character(4096) :: collection, output, summary
    character(:), allocatable :: directory, path
    integer :: status, i, unit, last_separator

    if (command_argument_count() < 2 .or. command_argument_count() > 3) &
        error stop 'Usage: example_probe_history series.pvd history.csv [summary.csv]'
    call get_command_argument(1,collection)
    call get_command_argument(2,output)
    call ForVtkPVDRead(trim(collection),entries,status)
    if (status /= 0 .or. size(entries)==0) error stop 'Cannot read PVD series'
    last_separator = scan(trim(collection),'/'//achar(92),back=.true.)
    directory = collection(:last_separator)

    ! Keep this probe at a fixed physical position as the source mesh changes.
    call points%New()
    if (points%InsertNextPoint([0.5_rp,0.25_rp,0.5_rp]) /= 0_id) error stop 'Cannot create probe'
    call location%New()
    call location%SetPoints(points)
    call probe%New()
    call probe%SetInputData(location)
    allocate(values(size(entries)),valid(size(entries)))
    do i=1,size(entries)
        if (entries(i)%part/=0) error stop 'This example expects one VTU per time step'
        if (i>1) then
            if (entries(i)%timestep<=entries(i-1)%timestep) error stop 'Expected increasing time steps'
        end if
        path = trim(entries(i)%file)
        if (scan(path(1:1),'/'//achar(92))==0 .and. index(path,':')/=2) path=directory//path
        call sample_step(path,values(i),valid(i))
    end do
    call probe%Delete()
    call location%Delete()
    call points%Delete()

    open(newunit=unit,file=trim(output),status='replace',action='write',decimal='point')
    write(unit,'(a)') 'time,temperature,valid'
    do i=1,size(entries)
        if (valid(i)) then
            write(unit,'(es24.16e3,",",es24.16e3,",1")') entries(i)%timestep,values(i)
        else
            write(unit,'(es24.16e3,",,0")') entries(i)%timestep
        end if
    end do
    close(unit)
    if (command_argument_count() == 3) then
        call get_command_argument(3,summary)
        call write_statistics(trim(summary))
    end if

contains
    subroutine write_statistics(filename)
        character(*), intent(in) :: filename
        real(rp) :: duration, integral, dt
        integer :: k, nvalid, u

        duration = 0._rp
        integral = 0._rp
        nvalid = count(valid)
        do k = 2, size(entries)
            ! Interpolate only between two consecutive valid samples.
            if (.not. (valid(k-1) .and. valid(k))) cycle
            dt = entries(k)%timestep - entries(k-1)%timestep
            duration = duration + dt
            integral = integral + dt * (0.5_rp*values(k-1) + 0.5_rp*values(k))
        end do

        open(newunit=u,file=filename,status='replace',action='write',decimal='point')
        write(u,'(a)') 'valid_samples,minimum,maximum,valid_duration,time_mean'
        write(u,'(i0,",")',advance='no') nvalid
        if (nvalid > 0) then
            write(u,'(2(es24.16e3,","))',advance='no') minval(values,mask=valid), maxval(values,mask=valid)
        else
            write(u,'(a)',advance='no') ',,'
        end if
        write(u,'(es24.16e3,",")',advance='no') duration
        if (duration > 0._rp) then
            write(u,'(es24.16e3)') integral / duration
        else
            write(u,'(a)') ''
        end if
        close(u)
    end subroutine

    subroutine sample_step(filename,value,inside)
        character(*), intent(in) :: filename
        real(rp), intent(out) :: value
        logical, intent(out) :: inside
        type(vtkXMLUnstructuredGridReader) :: reader
        type(vtkUnstructuredGrid) :: grid
        type(vtkPolyData) :: result_mesh
        type(vtkPointData) :: fields
        type(vtkDataArray) :: temperature, mask
        logical :: ok

        call reader%New()
        call reader%SetFileName(filename)
        call reader%Update(ok)
        if (.not. ok) error stop 'Cannot read time-step VTU'
        call reader%GetOutput(grid)
        call probe%SetSourceData(grid)
        call probe%Update()
        call probe%GetOutput(result_mesh)
        call result_mesh%GetPointData(fields)
        call fields%GetArray('Temperature',temperature)
        call fields%GetArray('vtkValidPointMask',mask)
        if (temperature%GetNumberOfComponents()/=1 .or. temperature%GetNumberOfTuples()/=1_id) &
            error stop 'Missing scalar Temperature'
        if (mask%GetNumberOfTuples()/=1_id) error stop 'Missing validity mask'
        inside = mask%GetComponent(0_id,0_ip)/=0._rp
        value = temperature%GetComponent(0_id,0_ip)
        call mask%Delete()
        call temperature%Delete()
        call fields%Delete()
        call result_mesh%Delete()
        call grid%Delete()
        call reader%Delete()
    end subroutine
end program
