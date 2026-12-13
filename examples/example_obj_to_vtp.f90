program example_obj_to_vtp
    use vtkOBJReader_m, only: vtkOBJReader
    use vtkPolyData_m, only: vtkPolyData
    use vtkXMLPolyDataWriter_m, only: vtkXMLPolyDataWriter
    implicit none

    type(vtkOBJReader) :: reader
    type(vtkPolyData) :: mesh
    type(vtkXMLPolyDataWriter) :: writer
    character(4096) :: input, output
    logical :: ok

    if (command_argument_count() /= 2) error stop 'Usage: example_obj_to_vtp input.obj output.vtp'
    call get_command_argument(1, input)
    call get_command_argument(2, output)
    call reader%New()
    call reader%SetFileName(trim(input))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read OBJ surface'
    call reader%GetOutput(mesh)

    call writer%New()
    call writer%SetFileName(trim(output))
    call writer%SetInputData(mesh)
    if (writer%Write() /= 1) error stop 'Cannot write VTP surface'
    print '(a,i0,a,i0)', 'VTP written: points=', mesh%GetNumberOfPoints(), ' cells=', mesh%GetNumberOfCells()
    call writer%Delete()
    call mesh%Delete()
    call reader%Delete()
end program
