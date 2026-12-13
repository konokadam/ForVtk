program example_stl_roundtrip
    use vtk_precision_m, only: rp, ip, id
    use vtkSTLReader_m
    use vtkSTLWriter_m
    use vtkPolyData_m
    use vtkPoints_m
    use vtkPolyDataMapper_m
    use vtkActor_m
    use vtkProperty_m
    use vtkRenderer_m
    use vtkRenderWindow_m
    use vtkRenderWindowInteractor_m
    implicit none

    type(vtkPolyData) :: source, rebuilt, reread
    real(rp), allocatable :: xyz(:,:)
    integer(id), allocatable :: triangles(:,:)
    character(:), allocatable :: input, prefix, mode

    if (command_argument_count() < 2 .or. command_argument_count() > 3) &
        error stop 'Usage: example_stl_roundtrip INPUT.stl OUTPUT_PREFIX [--no-gui]'
    input = argument(1)
    prefix = argument(2)
    mode = argument(3)
    if (mode /= '' .and. mode /= '--no-gui') error stop 'Unknown display option'

    call read_mesh(input, source)
    call copy_geometry(source, xyz, triangles)
    call source%Delete()

    ! The new mesh owns points and faces constructed from ordinary Fortran arrays.
    call build_mesh(xyz, triangles, rebuilt)
    call write_mesh(rebuilt, prefix//'_ascii.stl', .false.)
    call write_mesh(rebuilt, prefix//'_binary.stl', .true.)
    call rebuilt%Delete()

    call read_mesh(prefix//'_binary.stl', reread)
    print *, 'Reopened STL: points =', reread%GetNumberOfPoints(), ' faces =', reread%GetNumberOfCells()
    if (mode == '') call display_mesh(reread)
    call reread%Delete()

contains
    function argument(index) result(value)
        integer, intent(in) :: index
        character(:), allocatable :: value
        integer :: length

        if (index > command_argument_count()) then
            value = ''
            return
        end if
        call get_command_argument(index, length=length)
        allocate(character(length) :: value)
        call get_command_argument(index, value)
    end function

    subroutine read_mesh(path, mesh)
        character(*), intent(in) :: path
        type(vtkPolyData), intent(inout) :: mesh
        type(vtkSTLReader) :: reader
        logical :: ok

        call reader%New()
        call reader%SetFileName(path)
        call reader%Update(ok)
        if (.not. ok) then
            print *, 'Cannot read ', path
            error stop 1
        end if
        call reader%GetOutput(mesh)
        call reader%Delete()
    end subroutine

    subroutine copy_geometry(mesh, coords, faces)
        type(vtkPolyData), intent(in) :: mesh
        real(rp), allocatable, intent(out) :: coords(:,:)
        integer(id), allocatable, intent(out) :: faces(:,:)
        type(vtkPoints) :: points
        integer(id), allocatable :: vertices(:)
        integer(id) :: i
        integer(ip) :: status
        logical :: ok

        ! Column indices and connectivity both follow zero-based VTK numbering.
        allocate(coords(3,0:mesh%GetNumberOfPoints()-1), faces(3,0:mesh%GetNumberOfCells()-1))
        call mesh%GetPoints(points)
        do i = 0, ubound(coords,2,kind=id)
            call points%GetPoint(i, coords(:,i), ok)
            if (.not. ok) error stop 'Cannot read point'
        end do
        call points%Delete()

        do i = 0, ubound(faces,2,kind=id)
            call mesh%GetCellPointIds(i, vertices, status)
            if (status /= 0 .or. size(vertices) /= 3) error stop 'Expected triangle'
            faces(:,i) = vertices
        end do
    end subroutine

    subroutine build_mesh(coords, faces, mesh)
        real(rp), intent(in) :: coords(:,0:)
        integer(id), intent(in) :: faces(:,0:)
        type(vtkPolyData), intent(inout) :: mesh
        type(vtkPoints) :: points
        integer(id) :: i, inserted

        call points%New()
        do i = 0, ubound(coords,2,kind=id)
            inserted = points%InsertNextPoint(coords(:,i))
            if (inserted /= i) error stop 'Point insertion failed'
        end do
        call mesh%New()
        call mesh%SetPoints(points)
        call points%Delete()
        do i = 0, ubound(faces,2,kind=id)
            inserted = mesh%InsertNextCell(5_ip, faces(:,i)) ! VTK_TRIANGLE
            if (inserted < 0) error stop 'Triangle insertion failed'
        end do
    end subroutine

    subroutine write_mesh(mesh, path, binary)
        type(vtkPolyData), intent(in) :: mesh
        character(*), intent(in) :: path
        logical, intent(in) :: binary
        type(vtkSTLWriter) :: writer

        call writer%New()
        call writer%SetInputData(mesh)
        call writer%SetFileName(path)
        if (binary) then
            call writer%SetFileTypeToBinary()
        else
            call writer%SetFileTypeToASCII()
        end if
        if (writer%Write() /= 1) error stop 'STL write failed'
        call writer%Delete()
    end subroutine

    subroutine display_mesh(mesh)
        type(vtkPolyData), intent(in) :: mesh
        type(vtkPolyDataMapper) :: mapper
        type(vtkActor) :: actor
        type(vtkProperty) :: style
        type(vtkRenderer) :: renderer
        type(vtkRenderWindow) :: window
        type(vtkRenderWindowInteractor) :: interactor

        call mapper%New()
        call mapper%SetInputData(mesh)
        call actor%New()
        call actor%SetMapper(mapper)
        call actor%GetProperty(style)
        call style%SetEdgeVisibility(.true.)
        call renderer%New()
        call renderer%AddActor(actor)
        call renderer%ResetCamera()
        call window%New()
        call window%AddRenderer(renderer)
        call interactor%New()
        call interactor%SetRenderWindow(window)
        call interactor%Initialize()
        call window%Render()
        call interactor%Start()
        call interactor%Delete()
        call window%Delete()
        call renderer%Delete()
        call style%Delete()
        call actor%Delete()
        call mapper%Delete()
    end subroutine
end program
