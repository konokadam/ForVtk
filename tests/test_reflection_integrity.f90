program test_reflection_integrity
    use vtk_precision_m, only: rp, ip, id
    use vtkReflectionFilter_m
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    implicit none

    type(vtkUnstructuredGrid) :: grid
    type(vtkPoints) :: points
    type(vtkDoubleArray) :: pv, cv
    type(vtkPointData) :: pd
    type(vtkCellData) :: cd
    real(rp), parameter :: xyz(3,5) = reshape([ &
        1._rp, 0._rp, 0._rp, 3._rp, 0._rp, 0._rp, &
        1._rp, 2._rp, 0._rp, 1._rp, 0._rp, 3._rp, &
        1._rp, 0._rp, -2._rp], [3,5])
    integer, parameter :: conn(4,2) = reshape([1,2,3,4,1,3,2,5],[4,2])
    integer :: i
    integer(id) :: k

    call grid%New()
    call points%New()
    call pv%New()
    call cv%New()
    call pv%SetName('point_id_value')
    call cv%SetName('cell_id_value')
    call pv%SetNumberOfComponents(1)
    call cv%SetNumberOfComponents(1)
    do i = 1, 5
        k = points%InsertNextPoint(xyz(:,i))
        if (k /= int(i-1,id)) error stop 'insert point'
        k = pv%InsertNextTuple([real(100+i,rp)])
        if (k /= int(i-1,id)) error stop 'insert point scalar'
    end do
    call grid%SetPoints(points)
    do i = 1, 2
        k = grid%InsertNextCell(10, int(conn(:,i)-1,id))
        if (k /= int(i-1,id)) error stop 'insert tetrahedron'
        k = cv%InsertNextTuple([real(200+i,rp)])
        if (k /= int(i-1,id)) error stop 'insert cell scalar'
    end do
    call grid%GetPointData(pd)
    call grid%GetCellData(cd)
    if (pd%AddArray(pv) < 0) error stop 'point array'
    if (cd%AddArray(cv) < 0) error stop 'cell array'

    do i = 1, 3
        call check(i,.false.)
        call check(i,.true.)
    end do
    call pd%Delete()
    call cd%Delete()
    call pv%Delete()
    call cv%Delete()
    call grid%Delete()
    call points%Delete()
    print *, 'REF04_INTEGRITY_PASS'

contains

    subroutine check(axis,copyInput)
        integer, intent(in) :: axis
        logical, intent(in) :: copyInput
        type(vtkReflectionFilter) :: filter
        type(vtkUnstructuredGrid) :: output
        type(vtkPoints) :: op
        type(vtkPointData) :: opd
        type(vtkCellData) :: ocd
        type(vtkDoubleArray) :: pa, ca
        integer(id), allocatable :: ids(:)
        integer(ip) :: status
        integer :: n, c, j, m, source, side, pmap(10), sides(10)
        integer :: local(4), counts(5,2), cellcounts(2,2)
        real(rp) :: expected(3), actual(3), value, q(3,4), v
        logical :: ok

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
        call filter%SetCopyInput(copyInput)
        call filter%Update()
        call filter%GetOutput(output)
        call filter%Delete()
        n = merge(2,1,copyInput)
        if (output%GetNumberOfPoints() /= 5*n) error stop 'point count'
        if (output%GetNumberOfCells() /= 2*n) error stop 'cell count'
        call output%GetPoints(op)
        call output%GetPointData(opd)
        call output%GetCellData(ocd)
        call opd%GetArray('point_id_value',pa)
        call ocd%GetArray('cell_id_value',ca)
        if (pa%GetNumberOfTuples() /= 5*n) error stop 'point tuple count'
        if (ca%GetNumberOfTuples() /= 2*n) error stop 'cell tuple count'
        if (pa%GetNumberOfComponents() /= 1) error stop 'point components'
        if (ca%GetNumberOfComponents() /= 1) error stop 'cell components'

        ! Match points by their scalar identity and actual coordinates.
        counts = 0
        do j = 1, 5*n
            call pa%GetValue(int(j-1,id),value,ok)
            if (.not. ok) error stop 'read point scalar'
            m = nint(value)-100
            if (m < 1 .or. m > 5) error stop 'point identity'
            if (value /= real(100+m,rp)) error stop 'point scalar changed'
            call op%GetPoint(int(j-1,id),actual,ok)
            if (.not. ok) error stop 'read coordinate'
            expected = xyz(:,m)
            side = 1
            if (actual(axis) < -10._rp) then
                side = 2
                expected(axis) = -20._rp-expected(axis)
            end if
            if (any(abs(actual-expected) > 1.e-6_rp)) error stop 'coordinate'
            pmap(j) = m
            sides(j) = side
            counts(m,side) = counts(m,side)+1
        end do
        if (any(counts(:,2) /= 1)) error stop 'reflected point multiplicity'
        if (any(counts(:,1) /= n-1)) error stop 'original point multiplicity'

        ! Check cell identity, connectivity, shared vertices and signed volume.
        cellcounts = 0
        do c = 1, 2*n
            if (output%GetCellType(int(c-1,id)) /= 10) error stop 'tetra type'
            call output%GetCellPointIds(int(c-1,id),ids,status)
            if (status /= 0) error stop 'connectivity status'
            if (size(ids) /= 4) error stop 'connectivity size'
            call ca%GetValue(int(c-1,id),value,ok)
            if (.not. ok) error stop 'read cell scalar'
            source = nint(value)-200
            if (source < 1 .or. source > 2) error stop 'cell identity'
            if (value /= real(200+source,rp)) error stop 'cell scalar changed'
            if (any(ids < 0_id) .or. any(ids >= int(5*n,id))) error stop 'point id range'
            side = sides(int(ids(1))+1)
            do j = 1, 4
                m = int(ids(j))+1
                if (sides(m) /= side) error stop 'mixed original/reflected cell'
                local(j) = pmap(m)
                call op%GetPoint(ids(j),q(:,j),ok)
                if (.not. ok) error stop 'cell coordinate'
            end do
            do j = 1, 4
                if (count(local == conn(j,source)) /= 1) error stop 'cell topology'
            end do
            v = signed_volume(q)
            if (abs(v-signed_volume(xyz(:,conn(:,source)))) > 1.e-6_rp) &
                error stop 'signed volume or orientation'
            cellcounts(source,side) = cellcounts(source,side)+1
        end do
        if (any(cellcounts(:,2) /= 1)) error stop 'reflected cell multiplicity'
        if (any(cellcounts(:,1) /= n-1)) error stop 'original cell multiplicity'
        call ca%Delete()
        call pa%Delete()
        call ocd%Delete()
        call opd%Delete()
        call op%Delete()
        call output%Delete()
        print *, 'REF04_CASE_PASS axis=',axis,' copy=',copyInput
    end subroutine

    pure function signed_volume(q) result(v)
        real(rp), intent(in) :: q(3,4)
        real(rp) :: v, a(3), b(3), c(3)
        a = q(:,2)-q(:,1)
        b = q(:,3)-q(:,1)
        c = q(:,4)-q(:,1)
        v = dot_product(a,[b(2)*c(3)-b(3)*c(2), &
            b(3)*c(1)-b(1)*c(3), b(1)*c(2)-b(2)*c(1)])/6._rp
    end function
end program
