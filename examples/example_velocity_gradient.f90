program example_velocity_gradient
    use vtk_precision_m, only: rp, ip, id
    use vtkDataObject_m, only: FIELD_ASSOCIATION_POINTS
    use vtkXMLUnstructuredGridReader_m
    use vtkXMLUnstructuredGridWriter_m, only: vtkXMLUnstructuredGridWriter
    use vtkUnstructuredGrid_m
    use vtkGradientFilter_m
    use vtkPointData_m
    use vtkPoints_m, only: vtkPoints
    use vtkDataArray_m
    implicit none

    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkUnstructuredGrid) :: grid, derived
    type(vtkGradientFilter) :: filter
    type(vtkPointData) :: fields
    type(vtkDataArray) :: result_array, divergence_array, vorticity_array, q_array
    real(rp) :: jacobian(3,3), divergence, curl(3)
    real(rp), parameter :: expected(3,3) = reshape(real([1,4,-1, 2,-2,3, -3,5,6],rp), [3,3])
    real(rp) :: strain(3,3), spin(3,3), q, reference_strain(3,3), reference_q
    type(vtkPoints) :: points
    real(rp) :: xyz(3), local_gradient(3,3)
    logical :: check_invariants
    integer(id) :: n, point
    integer(ip) :: row, direction
    character(4096) :: input, mode, output
    logical :: ok

    call get_command_argument(1, input)
    call get_command_argument(2, mode)
    check_invariants = .true.
    reference_strain = 0._rp
    select case (trim(mode))
    case ('--rotation')
        reference_q = 4._rp
    case ('--shear')
        reference_q = 0._rp
        reference_strain(1,2) = 2._rp
        reference_strain(2,1) = 2._rp
    case ('--extension')
        reference_q = -4._rp
        reference_strain(1,1) = 2._rp
        reference_strain(2,2) = -2._rp
    case default
        check_invariants = .false.
    end select
    call reader%New()
    call reader%SetFileName(trim(input))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read VTU'
    call reader%GetOutput(grid)

    call filter%New()
    call filter%SetInputData(grid)
    call filter%SetInputScalars(FIELD_ASSOCIATION_POINTS, 'Velocity')
    call filter%SetResultArrayName('VelocityGradient')
    call filter%SetComputeDivergence(.true.)
    call filter%SetComputeVorticity(.true.)
    call filter%SetComputeQCriterion(.true.)
    call filter%Update()
    call filter%GetOutput(derived)
    call filter%Delete()

    if (command_argument_count() == 3) then
        call get_command_argument(3, output)
        call write_and_reopen(derived, trim(output))
    end if
    call derived%GetPointData(fields)
    call fields%GetArray('VelocityGradient', result_array)
    n = derived%GetNumberOfPoints()
    if (n <= 0 .or. result_array%GetNumberOfTuples() /= n) error stop 'Missing point gradients'
    if (result_array%GetNumberOfComponents() /= 9) error stop 'Expected a 3 by 3 velocity gradient'
    call fields%GetArray('Divergence', divergence_array)
    call fields%GetArray('Q-criterion', q_array)
    if (q_array%GetNumberOfComponents() /= 1 .or. q_array%GetNumberOfTuples() /= n) &
        error stop 'Invalid native Q array'
    call fields%GetArray('Vorticity', vorticity_array)
    if (divergence_array%GetNumberOfComponents() /= 1 .or. divergence_array%GetNumberOfTuples() /= n) &
        error stop 'Invalid native divergence array'
    if (vorticity_array%GetNumberOfComponents() /= 3 .or. vorticity_array%GetNumberOfTuples() /= n) &
        error stop 'Invalid native vorticity array'
    if (mode == '--bilinear') call derived%GetPoints(points)
    do point = 0_id, n-1_id
        ! J(i,j) = derivative of velocity component i along coordinate j.
        do row = 1, 3
            do direction = 1, 3
                jacobian(row,direction) = result_array%GetComponent(point, 3_ip*(row-1)+direction-1)
            end do
        end do
        if (mode == '--bilinear') then
            call points%GetPoint(point, xyz, ok)
            if (.not. ok) error stop 'Cannot read point coordinates'
            ! u = x*y, v = w = 0. Evaluate the exact derivatives at this mesh point.
            local_gradient = 0._rp
            local_gradient(1,1) = xyz(2)
            local_gradient(1,2) = xyz(1)
            if (.not. all(abs(jacobian-local_gradient) < 1.e-6_rp)) error stop 'Incorrect local gradient'
        end if
        strain = 0.5_rp * (jacobian + transpose(jacobian))
        spin = 0.5_rp * (jacobian - transpose(jacobian))
        q = 0.5_rp * (sum(spin**2) - sum(strain**2))
        if (.not. (abs(q_array%GetComponent(point,0_ip)-q) <= 1.e-6_rp * max(1._rp,abs(q)))) &
            error stop 'Native Q differs from tensor calculation'
        if (point == 0_id) print *, 'First point Q:', q
        if (check_invariants) then
            if (.not. all(abs(strain-reference_strain) < 1.e-6_rp)) error stop 'Incorrect strain-rate tensor'
            if (.not. (abs(q-reference_q) < 1.e-6_rp)) error stop 'Incorrect Q criterion'
        end if
        divergence = jacobian(1,1) + jacobian(2,2) + jacobian(3,3)
        curl = [jacobian(3,2)-jacobian(2,3), jacobian(1,3)-jacobian(3,1), jacobian(2,1)-jacobian(1,2)]
        if (.not. (abs(divergence_array%GetComponent(point,0_ip)-divergence) <= 1.e-6_rp * max(1._rp,abs(divergence)))) &
            error stop 'Native divergence differs from gradient trace'
        do direction = 1, 3
            if (.not. (abs(vorticity_array%GetComponent(point,direction-1_ip)-curl(direction)) <= &
                    1.e-6_rp * max(1._rp,abs(curl(direction))))) error stop 'Native vorticity differs from curl'
        end do
        if (mode == '--shear') then
            if (.not. (abs(divergence) < 1.e-6_rp)) error stop 'Incorrect shear divergence'
            if (.not. all(abs(curl-[0._rp,0._rp,-4._rp]) < 1.e-6_rp)) error stop 'Incorrect shear curl'
        end if
        if (point == 0_id) print *, 'First point divergence and curl:', divergence, curl
        if (trim(mode) == '--check') then
            if (.not. all(abs(jacobian-expected) < 1.e-6_rp)) error stop 'Incorrect gradient tensor'
            if (.not. (abs(divergence-5._rp) < 1.e-6_rp)) error stop 'Incorrect divergence'
            if (.not. all(abs(curl-[-2._rp,-2._rp,2._rp]) < 1.e-6_rp)) error stop 'Incorrect curl'
        end if
    end do
    if (mode == '--bilinear') then
        if (n /= 12_id) error stop 'Expected twelve bilinear samples'
        call points%Delete()
        print '(a)', 'GRAD08_PASS bilinear_points=12'
    end if
    call divergence_array%Delete()
    call q_array%Delete()
    call vorticity_array%Delete()
    call result_array%Delete()
    call fields%Delete()
    call derived%Delete()
    call grid%Delete()
    call reader%Delete()

    if (trim(mode) == '--check') then
        if (n /= 12_id) error stop 'Expected twelve points'
        print '(a)', 'GRAD02_PASS points=12 tensor_components=9 divergence=5 curl=(-2,-2,2)'
    end if
    if (check_invariants) then
        if (n /= 12_id) error stop 'Expected twelve points'
        print '(a,a,a,i0,a,f5.1)', 'GRAD03_PASS case=', trim(mode(3:)), ' points=', n, ' Q=', q
    end if
    if (mode == '--shear') print '(a)', 'GRAD04_PASS points=12 Q=0 Sxy=2 Syx=2 curl_z=-4'
    if (check_invariants .or. mode == '--check') print '(a,i0)', 'GRAD05_PASS native_divergence_vorticity points=', n
    if (check_invariants .or. mode == '--check') print '(a,i0)', 'GRAD06_PASS native_q points=', n
    if (command_argument_count() == 3) print '(a,i0)', 'GRAD07_PASS reopened_fields=4 points=', n

contains
    subroutine write_and_reopen(data, filename)
        type(vtkUnstructuredGrid), intent(inout) :: data
        character(*), intent(in) :: filename
        type(vtkXMLUnstructuredGridWriter) :: writer
        type(vtkXMLUnstructuredGridReader) :: disk_reader
        integer(id) :: original_points, original_cells
        logical :: read_ok

        original_points = data%GetNumberOfPoints()
        original_cells = data%GetNumberOfCells()
        call writer%New()
        call writer%SetFileName(filename)
        call writer%SetInputData(data)
        if (writer%Write() /= 1) error stop 'Cannot write derived VTU'
        call writer%Delete()
        call data%Delete()

        call disk_reader%New()
        call disk_reader%SetFileName(filename)
        call disk_reader%Update(read_ok)
        if (.not. read_ok) error stop 'Cannot reopen derived VTU'
        call disk_reader%GetOutput(data)
        call disk_reader%Delete()
        if (data%GetNumberOfPoints() /= original_points) error stop 'Reopened VTU point count changed'
        if (data%GetNumberOfCells() /= original_cells) error stop 'Reopened VTU cell count changed'
    end subroutine
end program
