program example_inverted_cells
    use vtk_precision_m, only: rp, ip, id
    use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
    use vtkXMLUnstructuredGridWriter_m, only: vtkXMLUnstructuredGridWriter
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkMeshQuality_m, only: vtkMeshQuality
    use vtkThreshold_m, only: vtkThreshold, THRESHOLD_UPPER
    use vtkDataObject_m, only: FIELD_ASSOCIATION_CELLS
    use vtkCellType_m, only: VTK_TETRA, VTK_HEXAHEDRON
    use vtkCellData_m, only: vtkCellData
    use vtkDataArray_m, only: vtkDataArray
    use ieee_arithmetic, only: ieee_is_finite
    implicit none

    type(vtkUnstructuredGrid) :: grid, measured, selected, reopened
    type(vtkMeshQuality) :: quality
    type(vtkThreshold) :: threshold
    type(vtkXMLUnstructuredGridWriter) :: writer
    character(4096) :: input, output, flag
    real(rp), allocatable :: values(:), saved(:)
    integer(id) :: i, n
    logical :: check

    call get_command_argument(1, input)
    call get_command_argument(2, output)
    call get_command_argument(3, flag)
    check = flag == '--check'
    if (len_trim(input)==0 .or. len_trim(output)==0 .or. input==output) &
        error stop 'Specify different input and output VTU paths'

    call read_grid(input, grid)
    n = grid%GetNumberOfCells()
    if (n == 0_id) error stop 'Empty grid'
    do i = 0_id, n-1_id
        select case (grid%GetCellType(i))
        case (VTK_TETRA, VTK_HEXAHEDRON)
            cycle
        case default
            error stop 'Only linear tetrahedra and hexahedra are supported'
        end select
    end do

    call quality%New()
    call quality%SetInputData(grid)
    call grid%Delete()
    call quality%SetHexQualityMeasureToScaledJacobian()
    call quality%SetTetQualityMeasureToScaledJacobian()
    call quality%SaveCellQualityOn()
    call quality%Update()
    call quality%GetOutput(measured)
    call quality%Delete()
    call read_quality(measured, values)
    if (size(values,kind=id) /= n) error stop 'Cell count changed'

    ! Invert the inclusive upper test (q >= 0) to select strictly negative q.
    call threshold%New()
    call threshold%SetInputData(measured)
    call measured%Delete()
    call threshold%SetInputArrayToProcess(0_ip, 0_ip, 0_ip, FIELD_ASSOCIATION_CELLS, 'Quality')
    call threshold%SetUpperThreshold(0._rp)
    call threshold%SetThresholdFunction(THRESHOLD_UPPER)
    call threshold%InvertOn()
    call threshold%Update()
    call threshold%GetOutput(selected)
    call threshold%Delete()
    if (selected%GetNumberOfCells() /= count(values < 0._rp,kind=id)) error stop 'Selection mismatch'

    call writer%New()
    call writer%SetFileName(trim(output))
    call writer%SetInputData(selected)
    if (writer%Write() /= 1) error stop 'VTU write failed'
    call writer%Delete()
    call read_grid(output, reopened)
    n = selected%GetNumberOfCells()
    if (reopened%GetNumberOfCells() /= n) error stop 'Reopened cell count'
    if (reopened%GetNumberOfPoints() /= selected%GetNumberOfPoints()) error stop 'Reopened point count'
    call read_quality(reopened, saved)
    if (any(saved >= 0._rp)) error stop 'Nonnegative quality exported'
    do i = 0_id, n-1_id
        if (selected%GetCellType(i) /= reopened%GetCellType(i)) error stop 'Cell type changed'
    end do
    print *, 'Input, zero, negative:', size(values), count(values==0._rp), n
    if (check) call check_fixture()
    call selected%Delete()
    call reopened%Delete()

contains
    subroutine read_grid(path, data)
        character(*), intent(in) :: path
        type(vtkUnstructuredGrid), intent(inout) :: data
        type(vtkXMLUnstructuredGridReader) :: reader
        logical :: ok

        call reader%New()
        call reader%SetFileName(trim(path))
        call reader%Update(ok)
        if (.not. ok) error stop 'VTU read failed'
        call reader%GetOutput(data)
        call reader%Delete()
    end subroutine

    subroutine read_quality(data, result)
        type(vtkUnstructuredGrid), intent(inout) :: data
        real(rp), allocatable, intent(out) :: result(:)
        type(vtkCellData) :: cells
        type(vtkDataArray) :: field
        integer(id) :: j, length

        length = data%GetNumberOfCells()
        allocate(result(length))
        if (length == 0_id) return
        call data%GetCellData(cells)
        call cells%GetArray('Quality', field)
        if (field%GetNumberOfTuples() /= length) error stop 'Quality tuples'
        if (field%GetNumberOfComponents() /= 1) error stop 'Quality components'
        do j = 1_id, length
            result(j) = field%GetComponent(j-1_id, 0_ip)
        end do
        if (.not. all(ieee_is_finite(result))) error stop 'Invalid quality'
        call field%Delete()
        call cells%Delete()
    end subroutine

    subroutine check_fixture()
        real(rp), parameter :: tol = max(1.e-12_rp, 32*epsilon(1._rp))
        real(rp), parameter :: skew = 1._rp/sqrt(2._rp)

        if (size(values) /= 6 .or. n /= 2_id) error stop 'Fixture counts'
        if (any(abs(values-[1._rp,skew,skew,-1._rp,-skew,0._rp]) > tol)) error stop 'Input quality'
        if (count(values == 0._rp) /= 1) error stop 'Zero case'
        if (reopened%GetNumberOfPoints() /= 12_id) error stop 'Unused points'
        if (reopened%GetCellType(0_id) /= VTK_HEXAHEDRON) error stop 'Expected hex'
        if (reopened%GetCellType(1_id) /= VTK_TETRA) error stop 'Expected tet'
        if (any(abs(saved-[-1._rp,-skew]) > tol)) error stop 'Reopened quality'
        print *, 'QUALITY03_PASS input=6 zero=1 inverted=2 points=12 reopened=2'
    end subroutine
end program
