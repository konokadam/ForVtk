program example_structured_grid
    use vtk_precision_m, only: rp, id, ip
    use vtkStructuredGrid_m, only: vtkStructuredGrid
    use vtkXMLStructuredGridReader_m, only: vtkXMLStructuredGridReader
    use vtkXMLStructuredGridWriter_m, only: vtkXMLStructuredGridWriter
    use vtkPoints_m, only: vtkPoints
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkDataArray_m, only: vtkDataArray
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    use vtkActor_m, only: vtkActor
    use vtkProperty_m, only: vtkProperty
    use vtkRenderer_m, only: vtkRenderer
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    implicit none

    type(vtkStructuredGrid) :: original, rebuilt, reloaded
    integer(ip) :: dims(3), check_dims(3)
    real(rp), allocatable :: xyz(:,:), temperature(:), pressure(:)
    real(rp), allocatable :: check_xyz(:,:), t(:), p(:)
    character(1024) :: input_file, output_file, mode
    real(rp) :: color_min, color_max

    if (command_argument_count() /= 3) error stop 'Usage: input.vts output.vts gui|nogui'
    call get_command_argument(1, input_file)
    call get_command_argument(2, output_file)
    call get_command_argument(3, mode)
    if (trim(input_file) == trim(output_file)) error stop 'Use a different output file'
    if (mode /= 'gui' .and. mode /= 'nogui') error stop 'Invalid mode'

    call ReadMesh(trim(input_file), original)
    call ExtractMesh(original, dims, xyz, temperature, pressure)
    ! Use one shared color range so the temperature change is visible.
    color_min = minval(temperature)
    color_max = maxval(temperature) + 10.0_rp
    if (mode == 'gui') call Visualize(original, 'Original file')
    call original%Delete()

    ! All calculations below use ordinary Fortran arrays, not VTK handles.
    ! The input mesh is no longer needed. Raise the temperature by 10 units.
    temperature = temperature + 10.0_rp
    call CreateMesh(rebuilt)
    call WriteMesh(rebuilt, trim(output_file))
    call ReadMesh(trim(output_file), reloaded)
    call ExtractMesh(reloaded, check_dims, check_xyz, t, p)

    ! Dimensions define topology; explicit XYZ coordinates define geometry.
    if (any(dims /= check_dims)) error stop 'Dimensions mismatch'
    if (any(shape(xyz) /= shape(check_xyz))) error stop 'Coordinate shape mismatch'
    if (any(abs(xyz-check_xyz) > 1.e-12_rp)) error stop 'Coordinate mismatch'
    if (rebuilt%GetNumberOfPoints() /= reloaded%GetNumberOfPoints()) error stop 'Point count mismatch'
    if (rebuilt%GetNumberOfCells() /= reloaded%GetNumberOfCells()) error stop 'Cell count mismatch'
    if (size(t) /= size(temperature) .or. size(p) /= size(pressure)) &
        error stop 'Field size mismatch'
    if (any(abs(t-temperature) > 1.e-9_rp)) error stop 'Temperature mismatch'
    if (any(abs(p-pressure) > 1.e-9_rp)) error stop 'Pressure mismatch'
    print *, 'TUTORIAL_VTS_DATA_PASS', reloaded%GetNumberOfPoints(), reloaded%GetNumberOfCells()

    if (mode == 'gui') then
        call Visualize(rebuilt, 'Rebuilt from Fortran arrays')
        call Visualize(reloaded, 'Reloaded output file')
        call Visualize(reloaded, 'Reloaded CellData Pressure', .true.)
        print *, 'TUTORIAL_GUI_RETURNED'
    end if
    call reloaded%Delete()
    call rebuilt%Delete()

contains

    subroutine ReadMesh(filename, mesh)
        character(*), intent(in) :: filename
        type(vtkStructuredGrid), intent(inout) :: mesh
        type(vtkXMLStructuredGridReader) :: reader
        logical :: ok

        call reader%New()
        call reader%SetFileName(filename)
        call reader%Update(ok)
        if (.not. ok) error stop 'Reader failed'
        call reader%GetOutput(mesh)
        ! GetOutput retains a reference; deleting the reader is safe.
        call reader%Delete()
        if (mesh%GetNumberOfPoints() < 1 .or. mesh%GetNumberOfCells() < 1) &
            error stop 'Empty mesh'
    end subroutine

    subroutine ExtractMesh(mesh, d, coords, temp, pres)
        type(vtkStructuredGrid), intent(in) :: mesh
        integer(ip), intent(out) :: d(3)
        real(rp), allocatable, intent(out) :: coords(:,:), temp(:), pres(:)
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDataArray) :: field
        type(vtkPoints) :: points
        integer(id) :: np, nc, j
        logical :: ok

        call mesh%GetDimensions(d)
        if (any(d < 1)) error stop 'Invalid dimensions'
        np = mesh%GetNumberOfPoints()
        nc = mesh%GetNumberOfCells()
        call mesh%GetPoints(points)
        if (points%GetNumberOfPoints() /= np) error stop 'Invalid points'
        allocate(coords(3,np))
        do j = 1, np
            call points%GetPoint(j-1_id, coords(:,j), ok)
            if (.not. ok) error stop 'GetPoint failed'
        end do
        call points%Delete()
        call mesh%GetPointData(pd)
        call mesh%GetCellData(cd)
        ! This tutorial selects two named scalar fields, not arbitrary arrays.
        call pd%GetArray('Temperature', field)
        call ExtractScalar(field, np, temp)
        call cd%GetArray('Pressure', field)
        call ExtractScalar(field, nc, pres)
        call field%Delete()
        call pd%Delete()
        call cd%Delete()
    end subroutine

    subroutine ExtractScalar(field, n, values)
        type(vtkDataArray), intent(in) :: field
        integer(id), intent(in) :: n
        real(rp), allocatable, intent(out) :: values(:)
        integer(id) :: j

        if (field%GetNumberOfTuples() /= n .or. field%GetNumberOfComponents() /= 1) &
            error stop 'Missing or incompatible scalar field'
        allocate(values(n))
        do j = 1, n
            values(j) = field%GetComponent(j-1_id, 0)
        end do
    end subroutine

    subroutine CreateMesh(mesh)
        type(vtkStructuredGrid), intent(inout) :: mesh
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDoubleArray) :: field
        type(vtkPoints) :: points
        integer(id) :: j

        call mesh%New()
        call mesh%SetDimensions(dims)
        call points%New()
        do j = 1, size(xyz,2,kind=id)
            if (points%InsertNextPoint(xyz(:,j)) /= j-1_id) error stop 'InsertNextPoint failed'
        end do
        call mesh%SetPoints(points)
        call points%Delete()
        if (mesh%GetNumberOfPoints() /= size(temperature,kind=id)) error stop 'Point count mismatch'
        if (mesh%GetNumberOfCells() /= size(pressure,kind=id)) error stop 'Cell count mismatch'
        ! AddArray retains the array; local wrappers can release their references.
        call mesh%GetPointData(pd)
        call mesh%GetCellData(cd)
        call MakeScalar(field, 'Temperature', temperature)
        if (pd%AddArray(field) < 0) error stop 'Add Temperature failed'
        call MakeScalar(field, 'Pressure', pressure)
        if (cd%AddArray(field) < 0) error stop 'Add Pressure failed'
        call field%Delete()
        call pd%Delete()
        call cd%Delete()
    end subroutine

    subroutine MakeScalar(field, name, values)
        type(vtkDoubleArray), intent(inout) :: field
        character(*), intent(in) :: name
        real(rp), intent(in) :: values(:)
        integer(id) :: j
        logical :: ok

        call field%Delete()
        call field%New()
        call field%SetName(name)
        call field%SetNumberOfComponents(1)
        call field%SetNumberOfTuples(size(values,kind=id), ok)
        if (.not. ok) error stop 'Array allocation failed'
        do j = 1, size(values,kind=id)
            call field%SetValue(j-1_id, values(j), ok)
            if (.not. ok) error stop 'SetValue failed'
        end do
    end subroutine

    subroutine WriteMesh(mesh, filename)
        type(vtkStructuredGrid), intent(in) :: mesh
        character(*), intent(in) :: filename
        type(vtkXMLStructuredGridWriter) :: writer

        call writer%New()
        call writer%SetFileName(filename)
        call writer%SetInputData(mesh)
        if (writer%Write() /= 1) error stop 'Writer failed'
        call writer%Delete()
    end subroutine

    subroutine Visualize(mesh, title, cell_mode)
        type(vtkStructuredGrid), intent(in) :: mesh
        character(*), intent(in) :: title
        logical, optional, intent(in) :: cell_mode
        logical :: use_cell
        real(rp) :: lo, hi
        character(16) :: field_name
        type(vtkLookupTable) :: lut
        type(vtkScalarBarActor) :: bar
        type(vtkDataSetMapper) :: mapper
        type(vtkActor) :: actor
        type(vtkProperty) :: prop
        type(vtkRenderer) :: renderer
        type(vtkRenderWindow) :: window
        type(vtkRenderWindowInteractor) :: interactor

        ! Map the named point field to colors and show internal mesh edges.
        use_cell = .false.
        if (present(cell_mode)) use_cell = cell_mode
        lo = color_min
        hi = color_max
        field_name = "Temperature"
        if (use_cell) then
            lo = minval(pressure)
            hi = maxval(pressure)
            field_name = "Pressure"
        end if
        if (hi <= lo) hi = lo + 1.0_rp
        call lut%New()
        call lut%SetRange(lo, hi)
        call lut%SetHueRange(0.667_rp, 0.0_rp)
        call lut%Build()

        call mapper%New()
        call mapper%SetInputData(mesh)
        if (use_cell) then
            call mapper%SetScalarModeToUseCellFieldData()
        else
            call mapper%SetScalarModeToUsePointFieldData()
        end if
        call mapper%SelectColorArray(trim(field_name))
        call mapper%SetLookupTable(lut)
        call mapper%SetScalarRange(lo, hi)
        call mapper%SetColorModeToMapScalars()
        call mapper%ScalarVisibilityOn()
        call actor%New()
        call actor%SetMapper(mapper)
        call actor%GetProperty(prop)
        call prop%SetRepresentationToSurface()
        call prop%SetEdgeVisibility(.true.)
        call renderer%New()
        call renderer%AddActor(actor)

        ! The legend and mapper share exactly the same lookup table.
        call bar%New()
        call bar%SetLookupTable(lut)
        call bar%SetTitle(trim(field_name))
        call bar%SetNumberOfLabels(5)
        call renderer%AddActor2D(bar)
        call renderer%SetBackground(0.15_rp, 0.18_rp, 0.22_rp)
        call renderer%ResetCamera()
        call window%New()
        call window%SetWindowName(title)
        call window%SetSize(900, 700)
        call window%AddRenderer(renderer)
        call interactor%New()
        call interactor%SetRenderWindow(window)
        call interactor%Initialize()
        call window%Render()
        call interactor%Start()
        call interactor%Delete()
        call window%Delete()
        call renderer%Delete()
        call prop%Delete()
        call actor%Delete()
        call mapper%Delete()
        call bar%Delete()
        call lut%Delete()
    end subroutine
end program example_structured_grid
