module vtkDataExtraction_m

    use vtk_precision_m, only: rp, id
    use vtkDataSet_m, only: vtkDataSet
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPolyData_m, only: vtkPolyData
    use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_long_long
    use vtkPoints_m, only: vtkPoints
    use vtkDataArray_m, only: vtkDataArray

    implicit none
    private

    public :: GetPointsArray, GetValuesArray, GetScalarArray, GetPolyDataTopology, GetUnstructuredGridTopology

interface GetPointsArray
        module procedure GetDataSetPointsArray
        module procedure GetUnstructuredGridPointsArray
        module procedure GetPolyDataPointsArray
    end interface GetPointsArray

    interface
        function c_poly_cell_size(poly, cellId) bind(c, name="fv_poly_cell_size") result(n)
            import :: c_ptr, c_long_long
            type(c_ptr), value :: poly
            integer(c_long_long), value :: cellId
            integer(c_long_long) :: n
        end function

        function c_poly_cell_type(poly, cellId) bind(c, name="fv_poly_cell_type") result(kind)
            import :: c_ptr, c_long_long, c_int
            type(c_ptr), value :: poly
            integer(c_long_long), value :: cellId
            integer(c_int) :: kind
        end function

        function c_poly_cell_ids(poly, cellId, ids, capacity) bind(c, name="fv_poly_cell_ids") result(n)
            import :: c_ptr, c_long_long
            type(c_ptr), value :: poly
            integer(c_long_long), value :: cellId, capacity
            integer(c_long_long), intent(out) :: ids(*)
            integer(c_long_long) :: n
        end function
        function c_grid_cell_size(grid, cellId) bind(c, name="fv_grid_cell_size") result(n)
            import :: c_ptr, c_long_long
            type(c_ptr), value :: grid
            integer(c_long_long), value :: cellId
            integer(c_long_long) :: n
        end function

        function c_grid_cell_type(grid, cellId) bind(c, name="fv_grid_cell_type") result(kind)
            import :: c_ptr, c_long_long, c_int
            type(c_ptr), value :: grid
            integer(c_long_long), value :: cellId
            integer(c_int) :: kind
        end function

        function c_grid_cell_ids(grid, cellId, ids, capacity) bind(c, name="fv_grid_cell_ids") result(n)
            import :: c_ptr, c_long_long
            type(c_ptr), value :: grid
            integer(c_long_long), value :: cellId, capacity
            integer(c_long_long), intent(out) :: ids(*)
            integer(c_long_long) :: n
        end function
    end interface

contains

    ! Output arrays use normal Fortran 1-based indexing:
    ! coordinates(component, point+1), values(component, tuple+1).
    ! VTK's 0-based indices remain unchanged at the binding boundary.

    subroutine GetDataSetPointsArray(dataset, coordinates)
        type(vtkDataSet), intent(in) :: dataset
        real(rp), allocatable, intent(out) :: coordinates(:,:)

        integer(id) :: n, i
        double precision :: xyz(3)
        logical :: ok

        n = int(dataset%GetNumberOfPoints(), kind=id)
        if (n < 0_id) error stop 'GetPointsArray: invalid dataset'

        allocate(coordinates(3, n))

        do i = 0_id, n - 1_id
            call dataset%GetPoint(i, xyz, ok)
            if (.not. ok) error stop 'GetPointsArray: GetPoint failed'
            coordinates(:, i + 1_id) = real(xyz, kind=rp)
        end do
    end subroutine GetDataSetPointsArray


    ! A vtkUnstructuredGrid is a distinct Fortran wrapper in the current
    ! binding, so this overload reads its vtkPoints without sharing handles.
    subroutine GetUnstructuredGridPointsArray(grid, coordinates)
        type(vtkUnstructuredGrid), intent(in) :: grid
        real(rp), allocatable, intent(out) :: coordinates(:,:)

        type(vtkPoints) :: points
        integer(id) :: n, i
        double precision :: xyz(3)
        logical :: ok

        n = int(grid%GetNumberOfPoints(), kind=id)
        if (n < 0_id) error stop 'GetPointsArray: invalid unstructured grid'

        call grid%GetPoints(points)
        allocate(coordinates(3, n))

        do i = 0_id, n - 1_id
            call points%GetPoint(i, xyz, ok)
            if (.not. ok) error stop 'GetPointsArray: vtkPoints GetPoint failed'

            coordinates(:, i + 1_id) = real(xyz, kind=rp)
        end do

        call points%Delete()
    end subroutine GetUnstructuredGridPointsArray



    ! Read vtkPolyData points through the existing vtkPoints wrapper.
    subroutine GetPolyDataPointsArray(poly, coordinates)
        type(vtkPolyData), intent(in) :: poly
        real(rp), allocatable, intent(out) :: coordinates(:,:)

        type(vtkPoints) :: points
        integer(id) :: n, i
        double precision :: xyz(3)
        logical :: ok

        n = int(poly%GetNumberOfPoints(), kind=id)
        if (n < 0_id) error stop 'GetPointsArray: invalid polydata'

        call poly%GetPoints(points)
        allocate(coordinates(3, n))

        do i = 0_id, n - 1_id
            call points%GetPoint(i, xyz, ok)
            if (.not. ok) error stop 'GetPointsArray: polydata point failed'
            coordinates(:, i + 1_id) = real(xyz, kind=rp)
        end do

        call points%Delete()
    end subroutine GetPolyDataPointsArray


    ! Compressed cell connectivity in VTK's global cell order.
    ! offsets(1)=0, offsets(i+1)-offsets(i) is cell i's size.
    ! connectivity holds zero-based point IDs; cellTypes holds VTK type IDs.
    subroutine GetPolyDataTopology(poly, offsets, connectivity, cellTypes)
        type(vtkPolyData), intent(in) :: poly
        integer(id), allocatable, intent(out) :: offsets(:), connectivity(:)
        integer, allocatable, intent(out) :: cellTypes(:)

        integer(id) :: nCells, i, n, copied, total

        nCells = int(poly%GetNumberOfCells(), kind=id)
        if (nCells < 0_id) error stop 'GetPolyDataTopology: invalid polydata'

        allocate(offsets(nCells + 1_id), cellTypes(nCells))
        offsets(1) = 0_id

        do i = 0_id, nCells - 1_id
            n = int(c_poly_cell_size(poly%GetInternalHandle(), int(i, c_long_long)), id)
            if (n < 0_id) error stop 'GetPolyDataTopology: invalid cell size'
            offsets(i + 2_id) = offsets(i + 1_id) + n
            cellTypes(i + 1_id) = int(c_poly_cell_type(poly%GetInternalHandle(), int(i, c_long_long)))
        end do

        total = offsets(nCells + 1_id)
        allocate(connectivity(total))

        do i = 0_id, nCells - 1_id
            n = offsets(i + 2_id) - offsets(i + 1_id)
            if (n == 0_id) cycle
            copied = int(c_poly_cell_ids(poly%GetInternalHandle(), int(i, c_long_long), &
                connectivity(offsets(i + 1_id) + 1_id:), int(n, c_long_long)), id)
            if (copied /= n) error stop 'GetPolyDataTopology: connectivity copy failed'
        end do
    end subroutine GetPolyDataTopology

    ! CSR-style cell topology. Connectivity retains VTK zero-based point IDs.
    subroutine GetUnstructuredGridTopology(grid, offsets, connectivity, cellTypes)
        type(vtkUnstructuredGrid), intent(in) :: grid
        integer(id), allocatable, intent(out) :: offsets(:), connectivity(:)
        integer, allocatable, intent(out) :: cellTypes(:)

        integer(id) :: nCells, i, n, copied, total

        nCells = int(grid%GetNumberOfCells(), kind=id)
        if (nCells < 0_id) error stop 'GetUnstructuredGridTopology: invalid grid'

        allocate(offsets(nCells + 1_id), cellTypes(nCells))
        offsets(1) = 0_id

        do i = 0_id, nCells - 1_id
            n = int(c_grid_cell_size(grid%GetInternalHandle(), int(i, c_long_long)), id)
            if (n < 0_id) error stop 'GetUnstructuredGridTopology: invalid cell size'
            if (n > huge(n) - offsets(i + 1_id)) &
                error stop 'GetUnstructuredGridTopology: connectivity size overflow'
            offsets(i + 2_id) = offsets(i + 1_id) + n
            cellTypes(i + 1_id) = int(c_grid_cell_type(grid%GetInternalHandle(), int(i, c_long_long)))
            if (cellTypes(i + 1_id) < 0) error stop 'GetUnstructuredGridTopology: invalid cell type'
        end do

        total = offsets(nCells + 1_id)
        allocate(connectivity(total))

        do i = 0_id, nCells - 1_id
            n = offsets(i + 2_id) - offsets(i + 1_id)
            if (n == 0_id) cycle
            copied = int(c_grid_cell_ids(grid%GetInternalHandle(), int(i, c_long_long), &
                connectivity(offsets(i + 1_id) + 1_id:), int(n, c_long_long)), id)
            if (copied /= n) error stop 'GetUnstructuredGridTopology: connectivity copy failed'
        end do
    end subroutine GetUnstructuredGridTopology


    subroutine GetValuesArray(dataArray, values)
        type(vtkDataArray), intent(in) :: dataArray
        real(rp), allocatable, intent(out) :: values(:,:)

        integer(id) :: n, i
        integer :: nc, j

        n = int(dataArray%GetNumberOfTuples(), kind=id)
        nc = dataArray%GetNumberOfComponents()

        if (n < 0_id .or. nc < 1) error stop 'GetValuesArray: invalid array'

        allocate(values(nc, n))

        do i = 0_id, n - 1_id
            do j = 0, nc - 1
                values(j + 1, i + 1_id) = &
                    real(dataArray%GetComponent(i, j), kind=rp)
            end do
        end do
    end subroutine GetValuesArray


    subroutine GetScalarArray(dataArray, values)
        type(vtkDataArray), intent(in) :: dataArray
        real(rp), allocatable, intent(out) :: values(:)

        real(rp), allocatable :: matrix(:,:)

        if (dataArray%GetNumberOfComponents() /= 1) &
            error stop 'GetScalarArray: array is not scalar'

        call GetValuesArray(dataArray, matrix)
        values = matrix(1, :)
    end subroutine GetScalarArray

end module vtkDataExtraction_m
