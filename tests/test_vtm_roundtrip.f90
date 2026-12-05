! VTM round-trip via native-style Fortran OOP reader/writer.
! Fixture generation and recursive verification are ForVtk-specific test helpers.
program test_vtm_roundtrip
    use vtk_precision_m, only: rp, ip
    use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double, c_char, c_null_char
    use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
    use vtkXMLMultiBlockDataReader_m, only: vtkXMLMultiBlockDataReader
    use vtkXMLMultiBlockDataWriter_m, only: vtkXMLMultiBlockDataWriter
    implicit none

    interface
        integer(c_int) function forvtk_vtm_create_fixture(filename) &
            bind(C, name='forvtk_vtm_create_fixture')
            import :: c_int, c_char
            character(kind=c_char), intent(in) :: filename(*)
        end function

        integer(c_int) function forvtk_vtm_roundtrip_compare(a, b, tolerance) &
            bind(C, name='forvtk_vtm_roundtrip_compare')
            import :: c_ptr, c_int, c_double
            type(c_ptr), value :: a, b
            real(c_double), value :: tolerance
        end function
        integer(c_int) function forvtk_vtm_roundtrip_negative_probe(a, b, tolerance) &
            bind(C, name='forvtk_vtm_roundtrip_negative_probe')
            import :: c_ptr, c_int, c_double
            type(c_ptr), value :: a, b
            real(c_double), value :: tolerance
        end function

    end interface

    type(vtkXMLMultiBlockDataReader) :: original_reader, restored_reader
    type(vtkXMLMultiBlockDataWriter) :: writer
    type(vtkMultiBlockDataSet) :: original, restored
    character(2048) :: input_path, output_path
    integer(ip) :: status
    real(rp), parameter :: tolerance = 1.0e-10_rp
    logical :: ok

    call get_paths(input_path, output_path)

    status = forvtk_vtm_create_fixture(trim(input_path) // c_null_char)
    if (status /= 1) error stop 'EM_FIXTURE_CREATION_FAILED'

    call read_multiblock(original_reader, original, trim(input_path))

    call writer%New()
    call writer%SetFileName(trim(output_path))
    call writer%SetInputData(original)
    status = writer%Write()
    if (status /= 1) error stop 'EM_WRITE_FAILED'
    print '(A,A)', 'EM_OUTPUT=', trim(output_path)

    call read_multiblock(restored_reader, restored, trim(output_path))

    status = forvtk_vtm_roundtrip_compare( &
        original%GetInternalHandle(), restored%GetInternalHandle(), real(tolerance, c_double))
    if (status /= 1) error stop 'EM_ROUNDTRIP_FAILED'

    if (command_argument_count() == 3) then
        block
            character(32) :: mode
            integer(ip) :: negative_status
            call get_command_argument(3, mode)
            if (trim(mode) /= '--negative') error stop 'EM_INVALID_MODE'
            negative_status = forvtk_vtm_roundtrip_negative_probe( &
                original%GetInternalHandle(), restored%GetInternalHandle(), real(tolerance, c_double))
            if (negative_status /= 1) error stop 'EM_NEGATIVE_PROBE_FAILED'
        end block
    end if

    print '(A)', 'VTM_ROUNDTRIP_PASS'

    call restored%Delete()
    call original%Delete()
    call writer%Delete()
    call restored_reader%Delete()
    call original_reader%Delete()

contains

    subroutine get_paths(input_file, output_file)
        character(*), intent(out) :: input_file, output_file

        if ((command_argument_count() /= 2 .and. command_argument_count() /= 3)) then
            print '(A)', 'Usage: test_vtm_roundtrip.exe INPUT.vtm OUTPUT.vtm'
            error stop 'EM_ARGUMENTS'
        end if

        call get_command_argument(1, input_file)
        call get_command_argument(2, output_file)
        if (len_trim(input_file) == 0 .or. len_trim(output_file) == 0) &
            error stop 'EM_EMPTY_PATH'
        if (trim(input_file) == trim(output_file)) &
            error stop 'EM_REFUSE_OVERWRITE_INPUT'
    end subroutine

    subroutine read_multiblock(reader, blocks, filename)
        type(vtkXMLMultiBlockDataReader), intent(inout) :: reader
        type(vtkMultiBlockDataSet), intent(inout) :: blocks
        character(*), intent(in) :: filename

        call reader%New()
        call reader%SetFileName(filename)
        call reader%Update(ok)
        if (.not. ok) error stop 'EM_READ_FAILED'
        call reader%GetOutput(blocks)
        if (blocks%GetNumberOfBlocks() /= 3) error stop 'EM_TOP_LEVEL_BLOCK_COUNT'
        print '(A,A)', 'EM_READ=', filename
    end subroutine

end program test_vtm_roundtrip
