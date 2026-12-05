program example_structured_vectors_cells

    ! Tests ForVtk helpers (not original VTK C++ API).
    use ForVtkPrecision_m, only: rp, id
    use ForVtkStructuredFields_m, only: &
        ForVtkGetStructuredFieldArray, ForVtkGetStructuredCounts
    use vtk_structured_common_m, only: vtkStructuredBase
    use vtkImageData_m, only: vtkImageData
    use vtkRectilinearGrid_m, only: vtkRectilinearGrid
    use vtkStructuredGrid_m, only: vtkStructuredGrid
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkPoints_m, only: vtkPoints

    implicit none

    type(vtkImageData) :: image
    type(vtkRectilinearGrid) :: rect
    type(vtkStructuredGrid) :: structured
    type(vtkDoubleArray) :: x, y, z
    type(vtkPoints) :: points
    real(rp) :: xyz(3)
    integer(id) :: i

    call image%New()
    call image%SetDimensions([2, 2, 2])
    call image%SetOrigin([0._rp, 0._rp, 0._rp])
    call image%SetSpacing([1._rp, 1._rp, 1._rp])
    call attach_fields(image)
    call verify_fields(image, 'VTI')

    call rect%New()
    call rect%SetDimensions([2, 2, 2])
    call create_axis(x)
    call create_axis(y)
    call create_axis(z)
    call rect%SetXCoordinates(x)
    call rect%SetYCoordinates(y)
    call rect%SetZCoordinates(z)
    call attach_fields(rect)
    call verify_fields(rect, 'VTR')

    call structured%New()
    call structured%SetDimensions([2, 2, 2])
    call points%New()

    do i = 0_id, 7_id
        xyz = [real(mod(i, 2_id), rp), &
               real(mod(i / 2_id, 2_id), rp), &
               real(i / 4_id, rp)]
        if (points%InsertNextPoint(xyz) /= i) error stop 'Point insertion failed'
    end do

    call structured%SetPoints(points)
    call attach_fields(structured)
    call verify_fields(structured, 'VTS')

    print *, 'Structured cell and vector extraction completed successfully.'

contains

    subroutine create_axis(array)
        type(vtkDoubleArray), intent(inout) :: array
        integer(id) :: j

        call array%New()
        call array%SetNumberOfComponents(1)

        do j = 0_id, 1_id
            if (array%InsertNextTuple([real(j, rp)]) < 0_id) &
                error stop 'Axis insertion failed'
        end do
    end subroutine create_axis

    subroutine attach_fields(dataset)
        class(vtkStructuredBase), intent(inout) :: dataset
        type(vtkDoubleArray) :: velocity, stress, pressure
        type(vtkPointData) :: pointData
        type(vtkCellData) :: cellData
        integer(id) :: j
        integer :: added
        logical :: ok

        call velocity%New()
        call velocity%SetName('Velocity')
        call velocity%SetNumberOfComponents(3)

        do j = 0_id, 7_id
            if (velocity%InsertNextTuple([real(j, rp), &
                real(2_id * j, rp), real(-j, rp)]) < 0_id) &
                error stop 'Velocity insertion failed'
        end do

        call pointData%New()
        added = pointData%AddArray(velocity)
        if (added < 0) error stop 'PointData AddArray failed'
        call dataset%ForVtkCopyPointData(pointData)

        call pressure%New()
        call pressure%SetName('Pressure')
        call pressure%SetNumberOfComponents(1)
        if (pressure%InsertNextTuple([125._rp]) < 0_id) &
            error stop 'Pressure insertion failed'

        call stress%New()
        call stress%SetName('Stress')
        call stress%SetNumberOfComponents(3)
        if (stress%InsertNextTuple([11._rp, 22._rp, 33._rp]) < 0_id) &
            error stop 'Stress insertion failed'

        call cellData%New()
        call cellData%SetScalars(pressure, ok)
        if (.not. ok) error stop 'CellData SetScalars failed'
        added = cellData%AddArray(stress)
        if (added < 0) error stop 'CellData AddArray failed'
        call dataset%ForVtkCopyCellData(cellData)
    end subroutine attach_fields

    subroutine verify_fields(dataset, label)
        class(vtkStructuredBase), intent(in) :: dataset
        character(*), intent(in) :: label
        real(rp), allocatable :: values(:,:)
        integer(id) :: nPoints, nCells
        integer :: j
        real(rp), parameter :: tol = 1.e-10_rp

        call ForVtkGetStructuredCounts(dataset, nPoints, nCells)
        if (nPoints /= 8_id .or. nCells /= 1_id) error stop 'Counts mismatch'

        call ForVtkGetStructuredFieldArray(dataset, 'point', 'Velocity', values)
        if (any(shape(values) /= [3, 8])) error stop 'Velocity shape mismatch'

        do j = 1, 8
            if (any(abs(values(:, j) - [real(j - 1, rp), &
                real(2 * (j - 1), rp), real(-(j - 1), rp)]) > tol)) &
                error stop 'Velocity values mismatch'
        end do

        call ForVtkGetStructuredFieldArray(dataset, 'cell', 'Pressure', values)
        if (any(shape(values) /= [1, 1])) error stop 'Pressure shape mismatch'
        if (abs(values(1, 1) - 125._rp) > tol) error stop 'Pressure value mismatch'

        call ForVtkGetStructuredFieldArray(dataset, 'cell', 'Stress', values)
        if (any(shape(values) /= [3, 1])) error stop 'Stress shape mismatch'
        if (any(abs(values(:, 1) - [11._rp, 22._rp, 33._rp]) > tol)) &
            error stop 'Stress values mismatch'

        print *, 'Verified: ', label, ' PointData vector, CellData scalar/vector, counts'
    end subroutine verify_fields

end program example_structured_vectors_cells
