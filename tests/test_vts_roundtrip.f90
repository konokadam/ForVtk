! native-style VTK OOP read/write, ForVtk-specific strict comparison.
program test_vts_roundtrip
    use vtk_precision_m, only: rp, ip
    use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double
    use vtkXMLStructuredGridReader_m, only: vtkXMLStructuredGridReader
    use vtkXMLStructuredGridWriter_m, only: vtkXMLStructuredGridWriter
    use vtkStructuredGrid_m, only: vtkStructuredGrid
    implicit none

    interface
        integer(c_int) function forvtk_vts_roundtrip_compare(a, b, tolerance) &
            bind(C, name='forvtk_vts_roundtrip_compare')
            import :: c_ptr, c_int, c_double
            type(c_ptr), value :: a, b
            real(c_double), value :: tolerance
        end function
        integer(c_int) function forvtk_vts_roundtrip_negative_probe(a, b, tolerance) &
            bind(C, name='forvtk_vts_roundtrip_negative_probe')
            import :: c_ptr, c_int, c_double
            type(c_ptr), value :: a, b
            real(c_double), value :: tolerance
        end function

    end interface

    type(vtkXMLStructuredGridReader) :: source_reader, result_reader
    type(vtkXMLStructuredGridWriter) :: writer
    type(vtkStructuredGrid) :: source, result
    character(2048) :: input_path, output_path
    integer(ip) :: status
    real(rp), parameter :: tolerance = 1.0e-10_rp
    logical :: ok

    call get_paths(input_path, output_path)
    call read_grid(source_reader, source, trim(input_path))

    call writer%New()
    call writer%SetFileName(trim(output_path))
    call writer%SetInputData(source)
    status = writer%Write()
    if (status /= 1) error stop 'EL_WRITE_FAILED'
    print '(A,A)', 'EL_OUTPUT=', trim(output_path)

    call read_grid(result_reader, result, trim(output_path))
    status = forvtk_vts_roundtrip_compare( &
        source%GetInternalHandle(), result%GetInternalHandle(), real(tolerance, c_double))
    if (status /= 1) error stop 'EL_ROUNDTRIP_FAIL'

    if (command_argument_count() == 3) then
        block
            character(32) :: mode
            integer(ip) :: negative_status
            call get_command_argument(3, mode)
            if (trim(mode) /= '--negative') error stop 'EL_INVALID_MODE'
            negative_status = forvtk_vts_roundtrip_negative_probe( &
                source%GetInternalHandle(), result%GetInternalHandle(), real(tolerance, c_double))
            if (negative_status /= 1) error stop 'EL_NEGATIVE_PROBE_FAILED'
        end block
    end if

    print '(A)', 'VTS_ROUNDTRIP_PASS'
    call result%Delete()
    call source%Delete()
    call writer%Delete()
    call result_reader%Delete()
    call source_reader%Delete()

contains

    subroutine get_paths(input_file, output_file)
        character(*), intent(out) :: input_file, output_file
        if ((command_argument_count() /= 2 .and. command_argument_count() /= 3)) then
            print '(A)', 'Usage: test_vts_roundtrip.exe INPUT.vts OUTPUT.vts'
            error stop 'EL_ARGUMENTS'
        end if
        call get_command_argument(1, input_file)
        call get_command_argument(2, output_file)
        if (len_trim(input_file) == 0 .or. len_trim(output_file) == 0) &
            error stop 'EL_EMPTY_PATH'
        if (trim(input_file) == trim(output_file)) error stop 'EL_REFUSE_OVERWRITE_INPUT'
    end subroutine

    subroutine read_grid(reader, grid, path)
        type(vtkXMLStructuredGridReader), intent(inout) :: reader
        type(vtkStructuredGrid), intent(inout) :: grid
        character(*), intent(in) :: path
        call reader%New()
        call reader%SetFileName(path)
        call reader%Update(ok)
        if (.not. ok) error stop 'EL_READ_FAILED'
        call reader%GetOutput(grid)
        if (grid%GetNumberOfPoints() <= 0 .or. grid%GetNumberOfCells() <= 0) &
            error stop 'EL_EMPTY_GRID'
        print '(A,A)', 'EL_READ=', path
    end subroutine
end program test_vts_roundtrip
