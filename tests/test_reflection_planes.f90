program test_reflection_planes
    use vtkReflectionFilter_m
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtk_precision_m, only: rp, ip, id
    implicit none

    type(vtkReflectionFilter) :: filter
    type(vtkUnstructuredGrid) :: grid, output
    type(vtkPoints) :: points, resultPoints
    real(rp), parameter :: xyz(3,4) = reshape([ &
        1._rp, 3._rp, 5._rp, 2._rp, 3._rp, 5._rp, &
        1._rp, 5._rp, 5._rp, 1._rp, 3._rp, 8._rp], [3,4])
    real(rp), parameter :: lo(3) = [1._rp, 3._rp, 5._rp]
    real(rp), parameter :: hi(3) = [2._rp, 5._rp, 8._rp]
    real(rp), parameter :: center = -2._rp
    integer(ip) :: mode, axis
    integer(id) :: k
    real(rp) :: plane

    call grid%New()
    call points%New()
    do k = 1_id, 4_id
        if (points%InsertNextPoint(xyz(:,k)) /= k-1_id) error stop 'insert point'
    end do
    call grid%SetPoints(points)
    k = grid%ForVtkInsertNextTriangle(0_id, 1_id, 2_id)
    if (k /= 0_id) error stop 'insert triangle 1'
    k = grid%ForVtkInsertNextTriangle(0_id, 1_id, 3_id)
    if (k /= 1_id) error stop 'insert triangle 2'

    call filter%New()
    call filter%SetInputData(grid)
    call filter%SetCenter(center)
    call filter%SetCopyInput(.false.)
    if (filter%GetCopyInput()) error stop 'copy false'
    call filter%SetFlipAllInputArrays(.true.)
    if (.not. filter%GetFlipAllInputArrays()) error stop 'flip true'
    call filter%FlipAllInputArraysOff()
    if (filter%GetFlipAllInputArrays()) error stop 'flip false'

    do mode = 0_ip, 8_ip
        select case (mode)
        case (USE_X_MIN)
            call filter%SetPlaneToXMin()
        case (USE_Y_MIN)
            call filter%SetPlaneToYMin()
        case (USE_Z_MIN)
            call filter%SetPlaneToZMin()
        case (USE_X_MAX)
            call filter%SetPlaneToXMax()
        case (USE_Y_MAX)
            call filter%SetPlaneToYMax()
        case (USE_Z_MAX)
            call filter%SetPlaneToZMax()
        case (USE_X)
            call filter%SetPlaneToX()
        case (USE_Y)
            call filter%SetPlaneToY()
        case (USE_Z)
            call filter%SetPlaneToZ()
        end select
        if (filter%GetPlane() /= mode) error stop 'plane selector'
        axis = mod(mode, 3_ip) + 1_ip
        select case (mode)
        case (0:2)
            plane = lo(axis)
        case (3:5)
            plane = hi(axis)
        case default
            plane = center
        end select
        call check_geometry(axis, plane, .false.)
        print *, 'REF03_PLANE_PASS mode=', mode
    end do

    call filter%SetPlane(USE_X)
    if (filter%GetPlane() /= USE_X) error stop 'set plane'
    call filter%SetCopyInput(.true.)
    if (.not. filter%GetCopyInput()) error stop 'copy true'
    call check_geometry(1_ip, center, .true.)
    call filter%CopyInputOff()
    call check_geometry(1_ip, center, .false.)
    call filter%CopyInputOn()
    call check_geometry(1_ip, center, .true.)

    call filter%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'REF03_PLANES_PASS'

contains

    subroutine check_geometry(axis, plane, copyInput)
        integer(ip), intent(in) :: axis
        real(rp), intent(in) :: plane
        logical, intent(in) :: copyInput
        real(rp) :: expected(3,8), actual(3)
        logical :: matched(8), ok, found
        integer :: n, j, i

        n = 4
        expected(:,1:4) = xyz
        expected(axis,1:4) = 2._rp*plane - xyz(axis,:)
        if (copyInput) then
            n = 8
            expected(:,5:8) = xyz
        end if
        call filter%Update()
        call filter%GetOutput(output)
        if (output%GetNumberOfPoints() /= int(n,id)) error stop 'point count'
        if (output%GetNumberOfCells() /= int(n/2,id)) error stop 'cell count'
        call output%GetPoints(resultPoints)
        matched = .false.
        do i = 1, n
            call resultPoints%GetPoint(int(i-1,id), actual, ok)
            if (.not. ok) error stop 'read point'
            found = .false.
            do j = 1, n
                if (matched(j)) cycle
                if (any(abs(actual-expected(:,j)) > 1.e-6_rp)) cycle
                matched(j) = .true.
                found = .true.
                exit
            end do
            if (.not. found) error stop 'unexpected reflected coordinate'
        end do
        if (.not. all(matched(1:n))) error stop 'missing coordinate'
        call resultPoints%Delete()
        call output%Delete()
    end subroutine
end program
