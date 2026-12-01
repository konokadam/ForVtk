module tutorial_vtu_m
    use vtk_precision_m, only: rp, id
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
    use vtkXMLUnstructuredGridWriter_m, only: vtkXMLUnstructuredGridWriter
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
    use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
    implicit none
    private
    public :: BuildVTU, CheckVTU

    ! Each cell owns a variable-length list of zero-based VTK point IDs.
    type :: cell_record
        integer :: kind
        integer(id), allocatable :: ids(:)
    end type

    type(cell_record), allocatable :: cells(:), check_cells(:)
    real(rp), allocatable :: xyz(:, :), temperature(:), pressure(:), cell_pressure(:)
    real(rp), allocatable :: check_xyz(:, :), t(:), p(:), cp(:)
    integer(id) :: i
    real(rp) :: color_min, color_max


contains
    subroutine BuildVTU(parent, target, index)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        type(vtkMultiBlockDataSet), intent(inout) :: target
        integer, intent(in) :: index
        type(vtkUnstructuredGrid) :: original, rebuilt
        logical :: ok

        call parent%GetBlock(index, original)
        if (original%GetNumberOfPoints() <= 0) error stop 'Invalid typed block VTU'
    call ExtractMesh(original, xyz, cells, temperature, pressure, cell_pressure)
        call original%Delete()
        color_min = minval(temperature)
        color_max = maxval(temperature) + 10.0_rp
        temperature = temperature + 10.0_rp
        call CreateMesh(rebuilt)
        call target%SetBlock(index, rebuilt, ok)
        if (.not. ok) error stop 'SetBlock VTU'
        call target%SetBlockName(index, 'VTU', ok)
        if (.not. ok) error stop 'SetBlockName VTU'
        call rebuilt%Delete()
    end subroutine

    subroutine CheckVTU(parent, index, gui)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        integer, intent(in) :: index
        logical, intent(in) :: gui
        type(vtkUnstructuredGrid) :: reloaded
        call parent%GetBlock(index, reloaded)
        if (reloaded%GetNumberOfPoints() <= 0) error stop 'Invalid reloaded block VTU'
    call ExtractMesh(reloaded, check_xyz, check_cells, t, p, cp)


    ! Verify topology, coordinates and every value of the three selected fields.
    if (size(check_cells) /= size(cells)) error stop 'Cell count mismatch'
    if (any(shape(check_xyz) /= shape(xyz))) error stop 'Point count mismatch'
    if (any(abs(check_xyz - xyz) > 1.e-6_rp)) error stop 'Coordinate mismatch'
    do i = 1, size(cells, kind=id)
        if (cells(i)%kind /= check_cells(i)%kind) error stop 'Cell type mismatch'
        if (size(cells(i)%ids) /= size(check_cells(i)%ids)) error stop 'Cell size mismatch'
        if (any(cells(i)%ids /= check_cells(i)%ids)) error stop 'Connectivity mismatch'
    end do
    if (any(abs(t-temperature) > 1.e-9_rp)) error stop 'Temperature mismatch'
    if (any(abs(p-pressure) > 1.e-9_rp)) error stop 'Pressure mismatch'
    if (any(abs(cp-cell_pressure) > 1.e-9_rp)) error stop 'CellPressure mismatch'

        print *, 'TUTORIAL_LEAF_PASS VTU', reloaded%GetNumberOfPoints(), reloaded%GetNumberOfCells()
        if (gui) call Visualize(reloaded, 'VTM reloaded VTU Temperature')
        call reloaded%Delete()
    end subroutine



    subroutine ExtractMesh(mesh, coordinates, topology, temp, pres, cellpres)
        type(vtkUnstructuredGrid), intent(in) :: mesh
        real(rp), allocatable, intent(out) :: coordinates(:, :), temp(:), pres(:), cellpres(:)
        type(cell_record), allocatable, intent(out) :: topology(:)
        type(vtkPoints) :: points
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDataArray) :: field
        integer(id) :: np, nc, j
        integer :: status
        logical :: ok

        np = mesh%GetNumberOfPoints()
        nc = mesh%GetNumberOfCells()
        allocate(coordinates(3,np), topology(nc))
        call mesh%GetPoints(points)
        ! Fortran arrays are one-based; VTK point and cell IDs are zero-based.
        do j = 1, np
            call points%GetPoint(j-1_id, coordinates(:,j), ok)
            if (.not. ok) error stop 'GetPoint failed'
        end do
        do j = 1, nc
            topology(j)%kind = mesh%GetCellType(j-1_id)
            call mesh%GetCellPointIds(j-1_id, topology(j)%ids, status)
            if (status /= 0 .or. topology(j)%kind < 0) error stop 'Cell extraction failed'
        end do
        call mesh%GetPointData(pd)
        call mesh%GetCellData(cd)
        ! This tutorial selects three named scalar fields, not arbitrary arrays.
        call pd%GetArray('Temperature', field)
        call ExtractScalar(field, np, temp)
        call pd%GetArray('Pressure', field)
        call ExtractScalar(field, np, pres)
        call cd%GetArray('CellPressure', field)
        call ExtractScalar(field, nc, cellpres)
        call field%Delete()
        call pd%Delete()
        call cd%Delete()
        call points%Delete()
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
        type(vtkUnstructuredGrid), intent(inout) :: mesh
        type(vtkPoints) :: points
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDoubleArray) :: field
        integer(id) :: j, index

        call points%New()
        do j = 1, size(xyz,2,kind=id)
            index = points%InsertNextPoint(xyz(:,j))
            if (index /= j-1_id) error stop 'Point insertion failed'
        end do
        call mesh%New()
        call mesh%SetPoints(points)
        call points%Delete()
        do j = 1, size(cells,kind=id)
            index = mesh%InsertNextCell(cells(j)%kind, cells(j)%ids)
            if (index /= j-1_id) error stop 'Cell insertion failed'
        end do
        ! AddArray retains the array; local wrappers can release their references.
        call mesh%GetPointData(pd)
        call mesh%GetCellData(cd)
        call MakeScalar(field, 'Temperature', temperature)
        if (pd%AddArray(field) < 0) error stop 'Add Temperature failed'
        call MakeScalar(field, 'Pressure', pressure)
        if (pd%AddArray(field) < 0) error stop 'Add Pressure failed'
        call MakeScalar(field, 'CellPressure', cell_pressure)
        if (cd%AddArray(field) < 0) error stop 'Add CellPressure failed'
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


    subroutine Visualize(mesh, title)
        type(vtkUnstructuredGrid), intent(in) :: mesh
        character(*), intent(in) :: title
        type(vtkLookupTable) :: lut
        type(vtkScalarBarActor) :: bar
        type(vtkDataSetMapper) :: mapper
        type(vtkActor) :: actor
        type(vtkProperty) :: prop
        type(vtkRenderer) :: renderer
        type(vtkRenderWindow) :: window
        type(vtkRenderWindowInteractor) :: interactor

        ! Map the named point field to colors and show internal mesh edges.
        call lut%New()
        call lut%SetRange(color_min, color_max)
        call lut%SetHueRange(0.667_rp, 0.0_rp)
        call lut%Build()

        call mapper%New()
        call mapper%SetInputData(mesh)
        call mapper%SetScalarModeToUsePointFieldData()
        call mapper%SelectColorArray('Temperature')
        call mapper%SetLookupTable(lut)
        call mapper%SetScalarRange(color_min, color_max)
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
        call bar%SetTitle('Temperature')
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
end module tutorial_vtu_m

module tutorial_vtp_m
    use vtk_precision_m, only: rp, id
    use vtkPolyData_m, only: vtkPolyData
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkXMLPolyDataWriter_m, only: vtkXMLPolyDataWriter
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
    use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
    implicit none
    private
    public :: BuildVTP, CheckVTP

    ! Each cell owns a variable-length list of zero-based VTK point IDs.
    type :: cell_record
        integer :: kind
        integer(id), allocatable :: ids(:)
    end type

    type(cell_record), allocatable :: cells(:), check_cells(:)
    real(rp), allocatable :: xyz(:, :), temperature(:), pressure(:)
    real(rp), allocatable :: check_xyz(:, :), t(:), p(:)
    integer(id) :: i
    real(rp) :: color_min, color_max


contains
    subroutine BuildVTP(parent, target, index)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        type(vtkMultiBlockDataSet), intent(inout) :: target
        integer, intent(in) :: index
        type(vtkPolyData) :: original, rebuilt
        logical :: ok

        call parent%GetBlock(index, original)
        if (original%GetNumberOfPoints() <= 0) error stop 'Invalid typed block VTP'
    call ExtractMesh(original, xyz, cells, temperature, pressure)
        call original%Delete()
        color_min = minval(temperature)
        color_max = maxval(temperature) + 10.0_rp
        temperature = temperature + 10.0_rp
        call CreateMesh(rebuilt)
        call target%SetBlock(index, rebuilt, ok)
        if (.not. ok) error stop 'SetBlock VTP'
        call target%SetBlockName(index, 'VTP', ok)
        if (.not. ok) error stop 'SetBlockName VTP'
        call rebuilt%Delete()
    end subroutine

    subroutine CheckVTP(parent, index, gui)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        integer, intent(in) :: index
        logical, intent(in) :: gui
        type(vtkPolyData) :: reloaded
        call parent%GetBlock(index, reloaded)
        if (reloaded%GetNumberOfPoints() <= 0) error stop 'Invalid reloaded block VTP'
    call ExtractMesh(reloaded, check_xyz, check_cells, t, p)


    ! Verify topology, coordinates and every value of the two selected fields.
    if (size(check_cells) /= size(cells)) error stop 'Cell count mismatch'
    if (any(shape(check_xyz) /= shape(xyz))) error stop 'Point count mismatch'
    if (any(abs(check_xyz - xyz) > 1.e-6_rp)) error stop 'Coordinate mismatch'
    do i = 1, size(cells, kind=id)
        if (cells(i)%kind /= check_cells(i)%kind) error stop 'Cell type mismatch'
        if (size(cells(i)%ids) /= size(check_cells(i)%ids)) error stop 'Cell size mismatch'
        if (any(cells(i)%ids /= check_cells(i)%ids)) error stop 'Connectivity mismatch'
    end do
    if (size(t) /= size(temperature) .or. size(p) /= size(pressure)) &
        error stop 'Field size mismatch'
    if (any(abs(t-temperature) > 1.e-9_rp)) error stop 'Temperature mismatch'
    if (any(abs(p-pressure) > 1.e-9_rp)) error stop 'Pressure mismatch'

        print *, 'TUTORIAL_LEAF_PASS VTP', reloaded%GetNumberOfPoints(), reloaded%GetNumberOfCells()
        if (gui) call Visualize(reloaded, 'VTM reloaded VTP Temperature')
        if (gui) call Visualize(reloaded, 'VTM reloaded VTP Pressure', .true.)
        call reloaded%Delete()
    end subroutine



    subroutine ExtractMesh(mesh, coordinates, topology, temp, pres)
        type(vtkPolyData), intent(in) :: mesh
        real(rp), allocatable, intent(out) :: coordinates(:, :), temp(:), pres(:)
        type(cell_record), allocatable, intent(out) :: topology(:)
        type(vtkPoints) :: points
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDataArray) :: field
        integer(id) :: np, nc, j
        integer :: status
        logical :: ok

        np = mesh%GetNumberOfPoints()
        nc = mesh%GetNumberOfCells()
        allocate(coordinates(3,np), topology(nc))
        call mesh%GetPoints(points)
        ! Fortran arrays are one-based; VTK point and cell IDs are zero-based.
        do j = 1, np
            call points%GetPoint(j-1_id, coordinates(:,j), ok)
            if (.not. ok) error stop 'GetPoint failed'
        end do
        do j = 1, nc
            topology(j)%kind = mesh%GetCellType(j-1_id)
            call mesh%GetCellPointIds(j-1_id, topology(j)%ids, status)
            if (status /= 0 .or. topology(j)%kind < 0) error stop 'Cell extraction failed'
        end do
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
        call points%Delete()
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
        type(vtkPolyData), intent(inout) :: mesh
        type(vtkPoints) :: points
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDoubleArray) :: field
        integer(id) :: j, index

        call points%New()
        do j = 1, size(xyz,2,kind=id)
            index = points%InsertNextPoint(xyz(:,j))
            if (index /= j-1_id) error stop 'Point insertion failed'
        end do
        call mesh%New()
        call mesh%SetPoints(points)
        call points%Delete()
        do j = 1, size(cells,kind=id)
            index = mesh%InsertNextCell(cells(j)%kind, cells(j)%ids)
            if (index /= j-1_id) error stop 'Cell insertion failed'
        end do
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


    subroutine Visualize(mesh, title, cell_mode)
        type(vtkPolyData), intent(in) :: mesh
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
end module tutorial_vtp_m

module tutorial_vtr_m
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
    use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
    implicit none
    private
    public :: BuildVTR, CheckVTR

    integer(ip) :: dims(3), check_dims(3)
    real(rp), allocatable :: x(:), y(:), z(:), temperature(:), pressure(:)
    real(rp), allocatable :: cx(:), cy(:), cz(:), t(:), p(:)
    real(rp) :: color_min, color_max


contains
    subroutine BuildVTR(parent, target, index)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        type(vtkMultiBlockDataSet), intent(inout) :: target
        integer, intent(in) :: index
        type(vtkRectilinearGrid) :: original, rebuilt
        logical :: ok

        call parent%GetBlock(index, original)
        if (original%GetNumberOfPoints() <= 0) error stop 'Invalid typed block VTR'
    call ExtractMesh(original, dims, x, y, z, temperature, pressure)
        call original%Delete()
        color_min = minval(temperature)
        color_max = maxval(temperature) + 10.0_rp
        temperature = temperature + 10.0_rp
        call CreateMesh(rebuilt)
        call target%SetBlock(index, rebuilt, ok)
        if (.not. ok) error stop 'SetBlock VTR'
        call target%SetBlockName(index, 'VTR', ok)
        if (.not. ok) error stop 'SetBlockName VTR'
        call rebuilt%Delete()
    end subroutine

    subroutine CheckVTR(parent, index, gui)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        integer, intent(in) :: index
        logical, intent(in) :: gui
        type(vtkRectilinearGrid) :: reloaded
        call parent%GetBlock(index, reloaded)
        if (reloaded%GetNumberOfPoints() <= 0) error stop 'Invalid reloaded block VTR'
    call ExtractMesh(reloaded, check_dims, cx, cy, cz, t, p)


    ! Dimensions and all three axes define the implicit topology.
    if (any(dims /= check_dims)) error stop 'Dimensions mismatch'
    call CompareAxis(x, cx)
    call CompareAxis(y, cy)
    call CompareAxis(z, cz)
    if (size(temperature,kind=id) /= reloaded%GetNumberOfPoints()) error stop 'Point count mismatch'
    if (size(pressure,kind=id) /= reloaded%GetNumberOfCells()) error stop 'Cell count mismatch'
    if (size(t) /= size(temperature) .or. size(p) /= size(pressure)) &
        error stop 'Field size mismatch'
    if (any(abs(t-temperature) > 1.e-9_rp)) error stop 'Temperature mismatch'
    if (any(abs(p-pressure) > 1.e-9_rp)) error stop 'Pressure mismatch'

        print *, 'TUTORIAL_LEAF_PASS VTR', reloaded%GetNumberOfPoints(), reloaded%GetNumberOfCells()
        if (gui) call Visualize(reloaded, 'VTM reloaded VTR Temperature')
        if (gui) call Visualize(reloaded, 'VTM reloaded VTR Pressure', .true.)
        call reloaded%Delete()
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
end module tutorial_vtr_m

module tutorial_vts_m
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
    use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
    implicit none
    private
    public :: BuildVTS, CheckVTS

    integer(ip) :: dims(3), check_dims(3)
    real(rp), allocatable :: xyz(:,:), temperature(:), pressure(:)
    real(rp), allocatable :: check_xyz(:,:), t(:), p(:)
    real(rp) :: color_min, color_max


contains
    subroutine BuildVTS(parent, target, index)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        type(vtkMultiBlockDataSet), intent(inout) :: target
        integer, intent(in) :: index
        type(vtkStructuredGrid) :: original, rebuilt
        logical :: ok

        call parent%GetBlock(index, original)
        if (original%GetNumberOfPoints() <= 0) error stop 'Invalid typed block VTS'
    call ExtractMesh(original, dims, xyz, temperature, pressure)
        call original%Delete()
        color_min = minval(temperature)
        color_max = maxval(temperature) + 10.0_rp
        temperature = temperature + 10.0_rp
        call CreateMesh(rebuilt)
        call target%SetBlock(index, rebuilt, ok)
        if (.not. ok) error stop 'SetBlock VTS'
        call target%SetBlockName(index, 'VTS', ok)
        if (.not. ok) error stop 'SetBlockName VTS'
        call rebuilt%Delete()
    end subroutine

    subroutine CheckVTS(parent, index, gui)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        integer, intent(in) :: index
        logical, intent(in) :: gui
        type(vtkStructuredGrid) :: reloaded
        call parent%GetBlock(index, reloaded)
        if (reloaded%GetNumberOfPoints() <= 0) error stop 'Invalid reloaded block VTS'
    call ExtractMesh(reloaded, check_dims, check_xyz, t, p)


    ! Dimensions define topology; explicit XYZ coordinates define geometry.
    if (any(dims /= check_dims)) error stop 'Dimensions mismatch'
    if (any(shape(xyz) /= shape(check_xyz))) error stop 'Coordinate shape mismatch'
    if (any(abs(xyz-check_xyz) > 1.e-12_rp)) error stop 'Coordinate mismatch'
    if (size(temperature,kind=id) /= reloaded%GetNumberOfPoints()) error stop 'Point count mismatch'
    if (size(pressure,kind=id) /= reloaded%GetNumberOfCells()) error stop 'Cell count mismatch'
    if (size(t) /= size(temperature) .or. size(p) /= size(pressure)) &
        error stop 'Field size mismatch'
    if (any(abs(t-temperature) > 1.e-9_rp)) error stop 'Temperature mismatch'
    if (any(abs(p-pressure) > 1.e-9_rp)) error stop 'Pressure mismatch'

        print *, 'TUTORIAL_LEAF_PASS VTS', reloaded%GetNumberOfPoints(), reloaded%GetNumberOfCells()
        if (gui) call Visualize(reloaded, 'VTM reloaded VTS Temperature')
        if (gui) call Visualize(reloaded, 'VTM reloaded VTS Pressure', .true.)
        call reloaded%Delete()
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
end module tutorial_vts_m

module tutorial_vti_m
    use vtk_precision_m, only: rp, id, ip
    use vtkImageData_m, only: vtkImageData
    use vtkXMLImageDataReader_m, only: vtkXMLImageDataReader
    use vtkXMLImageDataWriter_m, only: vtkXMLImageDataWriter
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
    use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
    implicit none
    private
    public :: BuildVTI, CheckVTI

    integer(ip) :: dims(3), check_dims(3)
    integer(ip) :: extent(6), check_extent(6)
    real(rp) :: origin(3), spacing(3), check_origin(3), check_spacing(3)
    real(rp), allocatable :: temperature(:), pressure(:)
    real(rp), allocatable :: t(:), p(:)
    real(rp) :: color_min, color_max


contains
    subroutine BuildVTI(parent, target, index)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        type(vtkMultiBlockDataSet), intent(inout) :: target
        integer, intent(in) :: index
        type(vtkImageData) :: original, rebuilt
        logical :: ok

        call parent%GetBlock(index, original)
        if (original%GetNumberOfPoints() <= 0) error stop 'Invalid typed block VTI'
    call ExtractMesh(original, dims, extent, origin, spacing, temperature, pressure)
        call original%Delete()
        color_min = minval(temperature)
        color_max = maxval(temperature) + 10.0_rp
        temperature = temperature + 10.0_rp
        call CreateMesh(rebuilt)
        call target%SetBlock(index, rebuilt, ok)
        if (.not. ok) error stop 'SetBlock VTI'
        call target%SetBlockName(index, 'VTI', ok)
        if (.not. ok) error stop 'SetBlockName VTI'
        call rebuilt%Delete()
    end subroutine

    subroutine CheckVTI(parent, index, gui)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        integer, intent(in) :: index
        logical, intent(in) :: gui
        type(vtkImageData) :: reloaded
        call parent%GetBlock(index, reloaded)
        if (reloaded%GetNumberOfPoints() <= 0) error stop 'Invalid reloaded block VTI'
    call ExtractMesh(reloaded, check_dims, check_extent, check_origin, check_spacing, t, p)


    ! Extent, origin and spacing define axis-aligned image geometry.
    if (any(dims /= check_dims)) error stop 'Dimensions mismatch'
    if (any(extent /= check_extent)) error stop 'Extent mismatch'
    if (any(abs(origin-check_origin) > 1.e-12_rp)) error stop 'Origin mismatch'
    if (any(abs(spacing-check_spacing) > 1.e-12_rp)) error stop 'Spacing mismatch'
    if (size(temperature,kind=id) /= reloaded%GetNumberOfPoints()) error stop 'Point count mismatch'
    if (size(pressure,kind=id) /= reloaded%GetNumberOfCells()) error stop 'Cell count mismatch'
    if (size(t) /= size(temperature) .or. size(p) /= size(pressure)) &
        error stop 'Field size mismatch'
    if (any(abs(t-temperature) > 1.e-9_rp)) error stop 'Temperature mismatch'
    if (any(abs(p-pressure) > 1.e-9_rp)) error stop 'Pressure mismatch'

        print *, 'TUTORIAL_LEAF_PASS VTI', reloaded%GetNumberOfPoints(), reloaded%GetNumberOfCells()
        if (gui) call Visualize(reloaded, 'VTM reloaded VTI Temperature')
        if (gui) call Visualize(reloaded, 'VTM reloaded VTI Pressure', .true.)
        call reloaded%Delete()
    end subroutine



    subroutine ExtractMesh(mesh, d, e, o, sp, temp, pres)
        type(vtkImageData), intent(in) :: mesh
        integer(ip), intent(out) :: d(3)
        integer(ip), intent(out) :: e(6)
        real(rp), intent(out) :: o(3), sp(3)
        real(rp), allocatable, intent(out) :: temp(:), pres(:)
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDataArray) :: field
        integer(id) :: np, nc, j
        logical :: ok

        call mesh%GetDimensions(d)
        if (any(d < 1)) error stop 'Invalid dimensions'
        np = mesh%GetNumberOfPoints()
        nc = mesh%GetNumberOfCells()
        call mesh%GetExtent(e)
        call mesh%GetOrigin(o)
        call mesh%GetSpacing(sp)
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
        type(vtkImageData), intent(inout) :: mesh
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDoubleArray) :: field
        integer(id) :: j

        call mesh%New()
        call mesh%SetExtent(extent)
        call mesh%SetOrigin(origin)
        call mesh%SetSpacing(spacing)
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


    subroutine Visualize(mesh, title, cell_mode)
        type(vtkImageData), intent(in) :: mesh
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
end module tutorial_vti_m
program example_multiblock
    use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
    use vtkXMLMultiBlockDataReader_m, only: vtkXMLMultiBlockDataReader
    use vtkXMLMultiBlockDataWriter_m, only: vtkXMLMultiBlockDataWriter
    use tutorial_vtu_m, only: BuildVTU, CheckVTU
    use tutorial_vtp_m, only: BuildVTP, CheckVTP
    use tutorial_vtr_m, only: BuildVTR, CheckVTR
    use tutorial_vts_m, only: BuildVTS, CheckVTS
    use tutorial_vti_m, only: BuildVTI, CheckVTI
    implicit none
    type(vtkMultiBlockDataSet) :: original, rebuilt, reloaded, group, target
    type(vtkXMLMultiBlockDataReader) :: reader
    type(vtkXMLMultiBlockDataWriter) :: writer
    character(1024) :: input_file, output_file, mode
    logical :: ok, gui
    integer :: g
    character(12), parameter :: names(0:1) = [character(12) :: 'Unstructured', 'Structured']

    if (command_argument_count() /= 3) error stop 'Usage: input.vtm output.vtm gui|nogui'
    call get_command_argument(1, input_file)
    call get_command_argument(2, output_file)
    call get_command_argument(3, mode)
    if (input_file == output_file) error stop 'Use distinct output file'
    if (mode /= 'gui' .and. mode /= 'nogui') error stop 'Invalid mode'
    gui = mode == 'gui'
    call ReadTree(input_file, original)
    call rebuilt%New()
    call rebuilt%SetNumberOfBlocks(2)
    call CheckName(original, 0, names(0))
    call original%GetBlock(0, group)
    if (group%GetNumberOfBlocks() /= 2) error stop 'Input group count'
    call target%New()
    call target%SetNumberOfBlocks(2)
    call CheckName(group, 0, 'VTU')
    call BuildVTU(group, target, 0)
    call CheckName(group, 1, 'VTP')
    call BuildVTP(group, target, 1)
    call rebuilt%SetBlock(0, target, ok)
    if (.not. ok) error stop 'Set group'
    call rebuilt%SetBlockName(0, trim(names(0)), ok)
    if (.not. ok) error stop 'Set group name'
    call target%Delete()
    call group%Delete()
    call CheckName(original, 1, names(1))
    call original%GetBlock(1, group)
    if (group%GetNumberOfBlocks() /= 3) error stop 'Input group count'
    call target%New()
    call target%SetNumberOfBlocks(3)
    call CheckName(group, 0, 'VTR')
    call BuildVTR(group, target, 0)
    call CheckName(group, 1, 'VTS')
    call BuildVTS(group, target, 1)
    call CheckName(group, 2, 'VTI')
    call BuildVTI(group, target, 2)
    call rebuilt%SetBlock(1, target, ok)
    if (.not. ok) error stop 'Set group'
    call rebuilt%SetBlockName(1, trim(names(1)), ok)
    if (.not. ok) error stop 'Set group name'
    call target%Delete()
    call group%Delete()
    call original%Delete()
    call writer%New()
    call writer%SetFileName(trim(output_file))
    call writer%SetInputData(rebuilt)
    if (writer%Write() /= 1) error stop 'VTM write failed'
    call writer%Delete()
    call rebuilt%Delete()
    call ReadTree(output_file, reloaded)
    call CheckName(reloaded, 0, names(0))
    call reloaded%GetBlock(0, group)
    if (group%GetNumberOfBlocks() /= 2) error stop 'Reloaded group count'
    call CheckName(group, 0, 'VTU')
    call CheckVTU(group, 0, gui)
    call CheckName(group, 1, 'VTP')
    call CheckVTP(group, 1, gui)
    call group%Delete()
    call CheckName(reloaded, 1, names(1))
    call reloaded%GetBlock(1, group)
    if (group%GetNumberOfBlocks() /= 3) error stop 'Reloaded group count'
    call CheckName(group, 0, 'VTR')
    call CheckVTR(group, 0, gui)
    call CheckName(group, 1, 'VTS')
    call CheckVTS(group, 1, gui)
    call CheckName(group, 2, 'VTI')
    call CheckVTI(group, 2, gui)
    call group%Delete()
    call reloaded%Delete()
    print *, 'TUTORIAL_VTM_DATA_PASS 5 273 207'
    if (gui) print *, 'TUTORIAL_GUI_RETURNED'
contains
    subroutine ReadTree(filename, tree)
        character(*), intent(in) :: filename
        type(vtkMultiBlockDataSet), intent(inout) :: tree
        call reader%New()
        call reader%SetFileName(trim(filename))
        call reader%Update(ok)
        if (.not. ok) error stop 'VTM read failed'
        call reader%GetOutput(tree)
        call reader%Delete()
        if (tree%GetNumberOfBlocks() /= 2) error stop 'Root count'
    end subroutine

    subroutine CheckName(parent, index, expected)
        type(vtkMultiBlockDataSet), intent(in) :: parent
        integer, intent(in) :: index
        character(*), intent(in) :: expected
        character(256) :: name
        logical :: success
        call parent%GetBlockName(index, name, success)
        if (.not. success .or. name /= expected) error stop 'Block name mismatch'
    end subroutine
end program example_multiblock
