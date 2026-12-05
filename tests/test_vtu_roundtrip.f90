! VTK XML VTU read -> write -> independent read -> compare.
! Native-style Fortran OOP reader/writer; ForVtk-specific comparison helper.
program test_vtu_roundtrip
    use vtk_precision_m, only: rp, ip
    use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double
    use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
    use vtkXMLUnstructuredGridWriter_m, only: vtkXMLUnstructuredGridWriter
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none

    interface
        integer(c_int) function forvtk_vtu_roundtrip_compare(a, b, tolerance) &
            bind(C, name='forvtk_vtu_roundtrip_compare')
            import :: c_ptr, c_int, c_double
            type(c_ptr), value :: a, b
            real(c_double), value :: tolerance
        end function
        integer(c_int) function forvtk_vtu_roundtrip_negative_probe(a, b, tolerance) &
            bind(C, name='forvtk_vtu_roundtrip_negative_probe')
            import :: c_ptr, c_int, c_double
            type(c_ptr), value :: a, b
            real(c_double), value :: tolerance
        end function

    end interface

    type(vtkXMLUnstructuredGridReader) :: first_reader, second_reader
    type(vtkXMLUnstructuredGridWriter) :: writer
    type(vtkUnstructuredGrid) :: original, restored
    character(2048) :: input_path, output_path
    logical :: ok
    integer(ip) :: write_status, compare_status
    real(rp), parameter :: tolerance = 1.0e-10_rp

    call parse_paths(input_path, output_path)
    call read_grid(first_reader, original, trim(input_path))

    call writer%New()
    call writer%SetFileName(trim(output_path))
    call writer%SetInputData(original)
    write_status = writer%Write()
    if (write_status /= 1) error stop 'EI_WRITE_FAILED'
    print '(A,A)', 'EI_OUTPUT=', trim(output_path)

    call read_grid(second_reader, restored, trim(output_path))
    compare_status = forvtk_vtu_roundtrip_compare( &
        original%GetInternalHandle(), restored%GetInternalHandle(), real(tolerance, c_double))
    if (compare_status /= 1) error stop 'EI_ROUNDTRIP_FAIL'

    if (command_argument_count() == 3) then
        block
            character(32) :: mode
            integer(ip) :: negative_status
            call get_command_argument(3, mode)
            if (trim(mode) /= '--negative') error stop 'EI_INVALID_MODE'
            negative_status = forvtk_vtu_roundtrip_negative_probe( &
                original%GetInternalHandle(), restored%GetInternalHandle(), real(tolerance, c_double))
            if (negative_status /= 1) error stop 'EI_NEGATIVE_PROBE_FAILED'
        end block
    end if

    print '(A)', 'VTU_ROUNDTRIP_PASS'
    call restored%Delete()
    call original%Delete()
    call writer%Delete()
    call second_reader%Delete()
    call first_reader%Delete()

contains

    subroutine parse_paths(source, destination)
        character(*), intent(out) :: source, destination
        if ((command_argument_count() /= 2 .and. command_argument_count() /= 3)) then
            print '(A)', 'Usage: test_vtu_roundtrip.exe INPUT.vtu OUTPUT.vtu'
            error stop 'EI_ARGUMENTS'
        end if
        call get_command_argument(1, source)
        call get_command_argument(2, destination)
        if (len_trim(source) == 0 .or. len_trim(destination) == 0) error stop 'EI_EMPTY_PATH'
        if (trim(source) == trim(destination)) error stop 'EI_REFUSE_OVERWRITE_INPUT'
    end subroutine

    subroutine read_grid(reader, grid, path)
        type(vtkXMLUnstructuredGridReader), intent(inout) :: reader
        type(vtkUnstructuredGrid), intent(inout) :: grid
        character(*), intent(in) :: path
        call reader%New()
        call reader%SetFileName(path)
        call reader%Update(ok)
        if (.not. ok) error stop 'EI_READ_FAILED'
        call reader%GetOutput(grid)
        if (grid%GetNumberOfPoints() <= 0 .or. grid%GetNumberOfCells() <= 0) &
            error stop 'EI_EMPTY_GRID'
        print '(A,A)', 'EI_READ=', path
    end subroutine

end program test_vtu_roundtrip
