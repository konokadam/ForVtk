! ForVtk helper module: NOT part of the original VTK C++ API.
! Extracts named PointData/CellData arrays from structured VTK datasets
! into native allocatable Fortran arrays, using existing native-style APIs.
module ForVtkStructuredFields_m

    use ForVtkPrecision_m, only: rp, id
    use ForVtkDataExtraction_m, only: ForVtkGetValuesArray
    use vtk_structured_common_m, only: vtkStructuredBase
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkDataArray_m, only: vtkDataArray

    implicit none
    private

    public :: ForVtkGetStructuredFieldArray
    public :: ForVtkGetStructuredCounts

contains

    ! ForVtk helper (not a native VTK method).
    ! association: 'point' or 'cell'; output(component, tuple), 1-based.
    subroutine ForVtkGetStructuredFieldArray(dataset, association, name, values)
        class(vtkStructuredBase), intent(in) :: dataset
        character(*), intent(in) :: association, name
        real(rp), allocatable, intent(out) :: values(:,:)

        type(vtkPointData) :: pointData
        type(vtkCellData) :: cellData
        type(vtkDataArray) :: array
        integer(id) :: expectedTuples

        select case (trim(association))
        case ('point')
            call dataset%GetPointData(pointData)
            call pointData%GetArray(name, array)
            expectedTuples = int(dataset%GetNumberOfPoints(), id)
        case ('cell')
            call dataset%GetCellData(cellData)
            call cellData%GetArray(name, array)
            expectedTuples = int(dataset%GetNumberOfCells(), id)
        case default
            error stop 'ForVtkGetStructuredFieldArray: association must be point or cell'
        end select

        if (expectedTuples < 0_id) error stop 'ForVtkGetStructuredFieldArray: invalid dataset'
        if (array%GetNumberOfComponents() < 1) &
            error stop 'ForVtkGetStructuredFieldArray: missing or invalid array'
        if (int(array%GetNumberOfTuples(), id) /= expectedTuples) &
            error stop 'ForVtkGetStructuredFieldArray: tuple count mismatch'

        call ForVtkGetValuesArray(array, values)

        call array%Delete()
        call pointData%Delete()
        call cellData%Delete()
    end subroutine ForVtkGetStructuredFieldArray

    ! ForVtk helper (not a native VTK method).
    ! Returns counts only; dimensions are deliberately not inferred.
    subroutine ForVtkGetStructuredCounts(dataset, nPoints, nCells)
        class(vtkStructuredBase), intent(in) :: dataset
        integer(id), intent(out) :: nPoints, nCells

        nPoints = int(dataset%GetNumberOfPoints(), id)
        nCells = int(dataset%GetNumberOfCells(), id)

        if (nPoints < 0_id .or. nCells < 0_id) &
            error stop 'ForVtkGetStructuredCounts: invalid dataset'
    end subroutine ForVtkGetStructuredCounts

end module ForVtkStructuredFields_m
