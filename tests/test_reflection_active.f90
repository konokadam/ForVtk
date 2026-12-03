program test_reflection_active
    use vtk_precision_m, only: rp, id
    use vtkReflectionFilter_m
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use iso_c_binding, only: c_ptr, c_int
    implicit none

    interface
        integer(c_int) function activate(p) bind(C, name="ref05b_activate")
            import c_ptr, c_int
            type(c_ptr), value :: p
        end function
    end interface

    type(vtkUnstructuredGrid) :: grid, output
    type(vtkPoints) :: points
    type(vtkPointData) :: pd, opd
    type(vtkCellData) :: cd, ocd
    type(vtkReflectionFilter) :: filter
    type(vtkDoubleArray) :: a, b
    integer :: axis, mode, association, n, i, j, t, side, field
    integer(id) :: k
    real(rp) :: values(9), expected(9), actual(9), signs(3)
    logical :: ok, flip
    character(2) :: name

    call grid%New()
    call points%New()
    k = points%InsertNextPoint([1._rp, 2._rp, 3._rp])
    k = points%InsertNextPoint([2._rp, 2._rp, 3._rp])
    k = points%InsertNextPoint([1._rp, 3._rp, 3._rp])
    call grid%SetPoints(points)
    k = grid%InsertNextCell(5, [0_id, 1_id, 2_id])
    call grid%GetPointData(pd)
    call grid%GetCellData(cd)
    do field = 1, 4
        n = min(field,3)*3
        if (field == 4) n = 3
        write(name,'(a,i1)') 'a', n
        if (field == 4) name = 'nm'
        values = [(real(i,rp),i=1,9)]
        do association = 1, 2
            call a%New()
            call a%SetName(name)
            call a%SetNumberOfComponents(n)
            do t = 1, merge(3,1,association==1)
                k = a%InsertNextTuple(values(:n))
            end do
            if (association == 1) then
                if (pd%AddArray(a) < 0) error stop 'point array'
            else
                if (cd%AddArray(a) < 0) error stop 'cell array'
            end if
            call a%Delete()
        end do
    end do

    if (activate(pd%GetInternalHandle()) /= 1) error stop "active point arrays"
    if (activate(cd%GetInternalHandle()) /= 1) error stop "active cell arrays"

    do axis = 1, 3
        do mode = 0, 1
            flip = mode == 1
            call filter%New()
            call filter%SetInputData(grid)
            select case(axis)
            case(1)
                call filter%SetPlaneToX()
            case(2)
                call filter%SetPlaneToY()
            case(3)
                call filter%SetPlaneToZ()
            end select
            call filter%SetCenter(-10._rp)
            call filter%CopyInputOn()
            call filter%SetFlipAllInputArrays(flip)
            call filter%Update()
            call filter%GetOutput(output)
            call output%GetPointData(opd)
            call output%GetCellData(ocd)
            signs = 1._rp
            signs(axis) = -1._rp
            do field = 1, 4
                n = min(field,3)*3
                if (field == 4) n = 3
                write(name,'(a,i1)') 'a', n
                if (field == 4) name = 'nm'
                expected = values
                if (flip .or. n == 3 .or. n == 9) then
                    select case(n)
                    case(3)
                        expected(:3) = values(:3)*signs
                    case(6)
                        expected(4:6) = values(4:6)* &
                            [signs(1)*signs(2), signs(2)*signs(3), signs(1)*signs(3)]
                    case(9)
                        do i = 1, 3
                            do j = 1, 3
                                k = 3*(i-1)+j
                                expected(k) = values(k)*signs(i)*signs(j)
                            end do
                        end do
                    end select
                end if
                do association = 1, 2
                    if (association == 1) then
                        call opd%GetArray(name,b)
                    else
                        call ocd%GetArray(name,b)
                    end if
                    t = merge(3,1,association==1)
                    if (b%GetNumberOfTuples() /= 2*t) error stop 'tuple count'
                    if (b%GetNumberOfComponents() /= n) error stop 'components'
                    do side = 0, 1
                        do i = 0, t-1
                            call b%GetTuple(int(side*t+i,id),actual(:n),ok)
                            if (.not. ok) error stop 'tuple read'
                            if (side == 0) then
                                if (any(abs(actual(:n)-values(:n)) > 1.e-6_rp)) error stop 'original'
                            else
                                if (any(abs(actual(:n)-expected(:n)) > 1.e-6_rp)) then
                                    print *, axis, mode, association, n, actual(:n), expected(:n)
                                    error stop 'reflected tuple'
                                end if
                            end if
                        end do
                    end do
                    call b%Delete()
                end do
            end do
            call opd%Delete()
            call ocd%Delete()
            call output%Delete()
            call filter%Delete()
            print *, 'REF05B_CASE_PASS axis=',axis,' flip=',flip
        end do
    end do
    call pd%Delete()
    call cd%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'REF05B_ACTIVE_PASS'
end program
