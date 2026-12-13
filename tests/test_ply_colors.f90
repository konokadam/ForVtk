program test_ply_colors
    use iso_c_binding, only: c_signed_char
    use vtkXMLPolyDataReader_m
    use vtkPLYReader_m
    use vtkPLYWriter_m
    use vtkPolyData_m
    use ForVtkPLYRGB_m
    implicit none

    type(vtkXMLPolyDataReader) :: source
    type(vtkPLYReader) :: reader
    type(vtkPLYWriter) :: writer
    type(vtkPolyData) :: mesh, reopened
    integer(c_signed_char) :: rgb(3,4), actual(3,4)
    integer, parameter :: expected(3,4) = reshape( &
        [255,0,0, 0,255,0, 0,0,255, 128,129,130], [3,4])
    character(4096) :: input, output
    character(16) :: mode
    logical :: ok

    call get_command_argument(1, input)
    call get_command_argument(2, output)
    call source%New()
    call source%SetFileName(trim(input))
    call source%Update(ok)
    if (.not. ok) error stop 'VTP read failed'
    call source%GetOutput(mesh)
    call ForVtkGetPointRGB(mesh, rgb, ok)
    if (.not. ok) error stop 'RGBA extraction failed'
    if (any(iand(int(rgb),255) /= expected)) error stop 'Incorrect RGB channels'

    ! Store the three color channels as unsigned bytes for PLY.
    call ForVtkSetPointRGB(mesh, rgb, ok)
    if (.not. ok) error stop 'RGB assignment failed'
    call writer%New()
    call writer%SetFileName(trim(output))
    call writer%SetInputData(mesh)
    call ForVtkSetPLYColorArray(writer,'RGB')
    call get_command_argument(3, mode)
    select case (trim(mode))
    case ('')
        call writer%SetFileTypeToBinary()
    case ('ascii')
        call writer%SetFileTypeToASCII()
    case default
        error stop 'Unknown PLY encoding'
    end select
    if (writer%Write() /= 1) error stop 'PLY write failed'

    call reader%New()
    call reader%SetFileName(trim(output))
    call reader%Update(ok)
    if (.not. ok) error stop 'PLY read failed'
    call reader%GetOutput(reopened)
    if (reopened%GetNumberOfCells() /= 2) error stop 'Unexpected cell count'
    call ForVtkGetPointRGB(reopened, actual, ok)
    if (.not. ok) error stop 'PLY colors missing'
    if (any(actual /= rgb)) error stop 'PLY colors changed'
    print '(a)', 'PLY01_PASS points=4 faces=2 rgb_channels=12'
end program
