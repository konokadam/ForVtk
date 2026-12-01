program example_rectilinear_grid
    use vtk_precision_m, only: rp, id, ip
    use vtkRectilinearGrid_m, only: vtkRectilinearGrid
    use vtkXMLRectilinearGridReader_m, only: vtkXMLRectilinearGridReader
    use vtkXMLRectilinearGridWriter_m, only: vtkXMLRectilinearGridWriter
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

    type(vtkRectilinearGrid) :: original, rebuilt, reloaded
    integer(ip) :: dims(3), check_dims(3)
    real(rp), allocatable :: x(:), y(:), z(:), temperature(:), pressure(:)
    real(rp), allocatable :: cx(:), cy(:), cz(:), t(:), p(:)
    character(1024) :: input_file, output_file, mode
    real(rp) :: color_min, color_max

    if (command_argument_count() /= 3) error stop 'Usage: input.vtr output.vtr gui|nogui'
    call get_command_argument(1, input_file)
    call get_command_argument(2, output_file)
    call get_command_argument(3, mode)
    if (trim(input_file) == trim(output_file)) error stop 'Use a different output file'
    if (mode /= 'gui' .and. mode /= 'nogui') error stop 'Invalid mode'

    call ReadMesh(trim(input_file), original)
    call ExtractMesh(original, dims, x, y, z, temperature, pressure)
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
    call ExtractMesh(reloaded, check_dims, cx, cy, cz, t, p)

    ! Dimensions and all three axes define the implicit topology.
    if (any(dims /= check_dims)) error stop 'Dimensions mismatch'
    call CompareAxis(x, cx)
    call CompareAxis(y, cy)
    call CompareAxis(z, cz)
    if (rebuilt%GetNumberOfPoints() /= reloaded%GetNumberOfPoints()) error stop 'Point count mismatch'
    if (rebuilt%GetNumberOfCells() /= reloaded%GetNumberOfCells()) error stop 'Cell count mismatch'
    if (size(t) /= size(temperature) .or. size(p) /= size(pressure)) &
        error stop 'Field size mismatch'
    if (any(abs(t-temperature) > 1.e-9_rp)) error stop 'Temperature mismatch'
    if (any(abs(p-pressure) > 1.e-9_rp)) error stop 'Pressure mismatch'
    print *, 'TUTORIAL_VTR_DATA_PASS', reloaded%GetNumberOfPoints(), reloaded%GetNumberOfCells()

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
        type(vtkRectilinearGrid), intent(inout) :: mesh
        type(vtkXMLRectilinearGridReader) :: reader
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

    subroutine CompareAxis(a, b)
        real(rp), intent(in) :: a(:), b(:)
        if (size(a) /= size(b)) error stop 'Axis size mismatch'
        if (any(abs(a-b) > 1.e-12_rp)) error stop 'Axis value mismatch'
    end subroutine

    subroutine ExtractMesh(mesh, d, ax, ay, az, temp, pres)
        type(vtkRectilinearGrid), intent(in) :: mesh
        integer(ip), intent(out) :: d(3)
        real(rp), allocatable, intent(out) :: ax(:), ay(:), az(:), temp(:), pres(:)
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDataArray) :: field
        integer(id) :: np, nc

        call mesh%GetDimensions(d)
        if (any(d < 1)) error stop 'Invalid dimensions'
        np = mesh%GetNumberOfPoints()
        nc = mesh%GetNumberOfCells()
        call mesh%GetXCoordinates(field)
        call ExtractScalar(field, int(d(1),id), ax)
        call mesh%GetYCoordinates(field)
        call ExtractScalar(field, int(d(2),id), ay)
        call mesh%GetZCoordinates(field)
        call ExtractScalar(field, int(d(3),id), az)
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
        type(vtkRectilinearGrid), intent(inout) :: mesh
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDoubleArray) :: field, ax, ay, az

        call mesh%New()
        call mesh%SetDimensions(dims)
        call MakeScalar(ax, 'XCoordinates', x)
        call MakeScalar(ay, 'YCoordinates', y)
        call MakeScalar(az, 'ZCoordinates', z)
        call mesh%SetXCoordinates(ax)
        call mesh%SetYCoordinates(ay)
        call mesh%SetZCoordinates(az)
        if (mesh%GetNumberOfPoints() /= size(temperature,kind=id)) error stop 'Point count mismatch'
        if (mesh%GetNumberOfCells() /= size(pressure,kind=id)) error stop 'Cell count mismatch'
        call ax%Delete()
        call ay%Delete()
        call az%Delete()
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
        type(vtkRectilinearGrid), intent(in) :: mesh
        character(*), intent(in) :: filename
        type(vtkXMLRectilinearGridWriter) :: writer

        call writer%New()
        call writer%SetFileName(filename)
        call writer%SetInputData(mesh)
        if (writer%Write() /= 1) error stop 'Writer failed'
        call writer%Delete()
    end subroutine

    subroutine Visualize(mesh, title, cell_mode)
        type(vtkRectilinearGrid), intent(in) :: mesh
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
end program example_rectilinear_grid
