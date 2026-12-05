program test_clip_table_geometry
    use vtk_precision_m, only: rp, id, ip
    use vtkTableBasedClipDataSet_m, only: vtkTableBasedClipDataSet
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtkBox_m, only: vtkBox
    use vtkSphere_m, only: vtkSphere
    use vtkCylinder_m, only: vtkCylinder
    use vtkImplicitBoolean_m, only: vtkImplicitBoolean
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPoints_m, only: vtkPoints
    implicit none

    type(vtkUnstructuredGrid) :: grid
    type(vtkPoints) :: points
    type(vtkBox) :: box
    type(vtkSphere) :: sphere
    type(vtkCylinder) :: cylinder
    type(vtkImplicitBoolean) :: region
    integer(id) :: k

    real(rp), parameter :: tol = 1.e-6_rp

    call grid%New()
    call points%New()
    k = points%InsertNextPoint([0._rp, 0._rp, 0._rp])
    k = points%InsertNextPoint([2._rp, 0._rp, 0._rp])
    k = points%InsertNextPoint([0._rp, 2._rp, 0._rp])
    k = points%InsertNextPoint([0._rp, 0._rp, 2._rp])
    call grid%SetPoints(points)
    k = grid%InsertNextCell(10, [0_id, 1_id, 2_id, 3_id])
    if (k /= 0_id) error stop 'input tetrahedron'
    call box%New()
    call box%SetBounds([-1._rp,1._rp,-1._rp,1._rp,-1._rp,1._rp])
    call sphere%New()
    call sphere%SetCenter([0._rp,0._rp,0._rp])
    call sphere%SetRadius(1._rp)
    call cylinder%New()
    call cylinder%SetCenter([0._rp,0._rp,0._rp])
    call cylinder%SetAxis([1._rp,1._rp,1._rp]/sqrt(3._rp))
    call cylinder%SetRadius(sqrt(2._rp/3._rp))
    call region%New()
    call region%AddFunction(box)
    call region%AddFunction(sphere)
    call region%SetOperationTypeToUnion()

    call check(box, 0.5_rp, 'BOX')
    call check(sphere, 0.25_rp, 'SPHERE')
    call check(cylinder, 0.25_rp, 'CYLINDER')
    call check(region, 0.5_rp, 'BOOLEAN_UNION')
    print *, 'CLIP_TABLE_GEOMETRY_PASS'

contains

    subroutine check(shape, fraction, name)
        class(vtkImplicitFunction), intent(in) :: shape
        real(rp), intent(in) :: fraction
        character(*), intent(in) :: name
        real(rp) :: positive, negative, expected

        ! VTK interpolates implicit values along the input cell edges.
        expected = (4._rp/3._rp)*fraction**3
        call measure(shape, fraction, .false., positive)
        call measure(shape, fraction, .true., negative)
        print *, name, ' POSITIVE=', positive, ' NEGATIVE=', negative
        if (abs(negative-expected) > tol) error stop 'negative volume'
        if (abs(positive-(4._rp/3._rp-expected)) > tol) error stop 'positive volume'
        if (abs(positive+negative-4._rp/3._rp) > tol) error stop 'total volume'
    end subroutine check

    subroutine measure(shape, fraction, reverse, volume)
        class(vtkImplicitFunction), intent(in) :: shape
        real(rp), intent(in) :: fraction
        logical, intent(in) :: reverse
        real(rp), intent(out) :: volume
        type(vtkTableBasedClipDataSet) :: clip
        type(vtkUnstructuredGrid) :: output
        type(vtkPoints) :: pts
        integer(id), allocatable :: ids(:)
        integer(id) :: i
        integer(ip) :: status
        integer :: j, l, cell_type
        real(rp) :: q(3,6), v, side
        logical :: ok

        call clip%New()
        call clip%SetInputData(grid)
        call clip%SetClipFunction(shape)
        call clip%SetValue(0._rp)
        call clip%SetInsideOut(reverse)
        call clip%Update()
        call clip%GetOutput(output)
        call clip%Delete()
        call output%GetPoints(pts)
        if (output%GetNumberOfCells() < 1_id) error stop 'empty output'
        side = merge(-1._rp, 1._rp, reverse)
        volume = 0._rp
        do i = 0_id, output%GetNumberOfCells()-1_id
            cell_type = output%GetCellType(i)
            call output%GetCellPointIds(i, ids, status)
            if (status /= 0) error stop 'connectivity'
            if (size(ids) > 6) error stop 'unexpected cell size'
            if (any(ids < 0_id) .or. any(ids >= output%GetNumberOfPoints())) error stop 'point id range'
            do j = 1, size(ids)
                do l = 1, j-1
                    if (ids(j) == ids(l)) error stop 'duplicate point id'
                end do
                call pts%GetPoint(ids(j), q(:,j), ok)
                if (.not. ok) error stop 'point read'
                if (side*(sum(q(:,j))-2._rp*fraction) < -tol) error stop 'wrong side'
                if (any(q(:,j) < -tol) .or. sum(q(:,j)) > 2._rp+tol) error stop 'outside input'
            end do
            select case(cell_type)
            case(10) ! VTK_TETRA
                if (size(ids) /= 4) error stop 'tetra size'
                v = tetra(q(:,1), q(:,2), q(:,3), q(:,4))
            case(13) ! VTK_WEDGE: three tetrahedra in native vertex order
                if (size(ids) /= 6) error stop 'wedge size'
                v = tetra(q(:,1), q(:,2), q(:,3), q(:,4)) &
                  + tetra(q(:,2), q(:,3), q(:,4), q(:,5)) &
                  + tetra(q(:,3), q(:,4), q(:,5), q(:,6))
            case default
                print *, 'UNEXPECTED_CELL_TYPE=', cell_type
                error stop 'cell type'
            end select
            if (v <= tol) error stop 'degenerate cell'
            volume = volume + v
        end do
    end subroutine measure

    pure function tetra(a,b,c,d) result(v)
        real(rp), intent(in) :: a(3), b(3), c(3), d(3)
        real(rp) :: v, u(3), w(3), t(3)
        u = b-a
        w = c-a
        t = d-a
        v = abs(u(1)*(w(2)*t(3)-w(3)*t(2)) &
              - u(2)*(w(1)*t(3)-w(3)*t(1)) &
              + u(3)*(w(1)*t(2)-w(2)*t(1)))/6._rp
    end function tetra
end program test_clip_table_geometry
