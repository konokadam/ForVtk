! VTP read/write/read and strict polydata comparison.
! ForVtk-specific validation helper is separate from the native-style VTK OOP API.
program test_vtp_roundtrip
    use vtk_precision_m, only: rp, ip
    use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_double
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkXMLPolyDataWriter_m, only: vtkXMLPolyDataWriter
    use vtkPolyData_m, only: vtkPolyData
    implicit none

    interface
        integer(c_int) function forvtk_vtp_roundtrip_compare(a, b, tolerance) &
            bind(C, name='forvtk_vtp_roundtrip_compare')
            import :: c_ptr, c_int, c_double
            type(c_ptr), value :: a, b
            real(c_double), value :: tolerance
        end function
        integer(c_int) function forvtk_vtp_roundtrip_negative_probe(a, b, tolerance) &
            bind(C, name='forvtk_vtp_roundtrip_negative_probe')
            import :: c_ptr, c_int, c_double
            type(c_ptr), value :: a, b
            real(c_double), value :: tolerance
        end function

    end interface

    type(vtkXMLPolyDataReader) :: source_reader, result_reader
    type(vtkXMLPolyDataWriter) :: writer
    type(vtkPolyData) :: source, result
    character(2048) :: input_path, output_path
    integer(ip) :: write_status, compare_status
    real(rp), parameter :: tolerance = 1.0e-10_rp
    logical :: ok

    call get_paths(input_path, output_path)
    call read_polydata(source_reader, source, trim(input_path))

    call writer%New()
    call writer%SetFileName(trim(output_path))
    call writer%SetInputData(source)
    write_status = writer%Write()
    if (write_status /= 1) error stop 'EJ_WRITE_FAILED'
    print '(A,A)', 'EJ_OUTPUT=', trim(output_path)

    call read_polydata(result_reader, result, trim(output_path))
    compare_status = forvtk_vtp_roundtrip_compare( &
        source%GetInternalHandle(), result%GetInternalHandle(), real(tolerance, c_double))
    if (compare_status /= 1) error stop 'EJ_ROUNDTRIP_FAIL'

    if (command_argument_count() == 3) then
        block
            character(32) :: mode
            integer(ip) :: negative_status
            call get_command_argument(3, mode)
            if (trim(mode) /= '--negative') error stop 'EJ_INVALID_MODE'
            negative_status = forvtk_vtp_roundtrip_negative_probe( &
                source%GetInternalHandle(), result%GetInternalHandle(), real(tolerance, c_double))
            if (negative_status /= 1) error stop 'EJ_NEGATIVE_PROBE_FAILED'
        end block
    end if

    print '(A)', 'VTP_ROUNDTRIP_PASS'
    call result%Delete()
    call source%Delete()
    call writer%Delete()
    call result_reader%Delete()
    call source_reader%Delete()

contains

    subroutine get_paths(input_file, output_file)
        character(*), intent(out) :: input_file, output_file

        if ((command_argument_count() /= 2 .and. command_argument_count() /= 3)) then
            print '(A)', 'Usage: test_vtp_roundtrip.exe INPUT.vtp OUTPUT.vtp'
            error stop 'EJ_ARGUMENTS'
        end if
        call get_command_argument(1, input_file)
        call get_command_argument(2, output_file)
        if (len_trim(input_file) == 0 .or. len_trim(output_file) == 0) error stop 'EJ_EMPTY_PATH'
        if (trim(input_file) == trim(output_file)) error stop 'EJ_REFUSE_OVERWRITE_INPUT'
    end subroutine

    subroutine read_polydata(reader, data, path)
        type(vtkXMLPolyDataReader), intent(inout) :: reader
        type(vtkPolyData), intent(inout) :: data
        character(*), intent(in) :: path

        call reader%New()
        call reader%SetFileName(path)
        call reader%Update(ok)
        if (.not. ok) error stop 'EJ_READ_FAILED'
        call reader%GetOutput(data)
        if (data%GetNumberOfPoints() <= 0 .or. data%GetNumberOfCells() <= 0) &
            error stop 'EJ_EMPTY_DATASET'
        print '(A,A)', 'EJ_READ=', path
    end subroutine

end program test_vtp_roundtrip
