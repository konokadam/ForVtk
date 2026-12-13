program example_vtu_to_stl
    use vtkXMLUnstructuredGridReader_m
    use vtkUnstructuredGrid_m
    use vtkDataSetSurfaceFilter_m
    use vtkTriangleFilter_m
    use vtkPolyData_m
    use vtkSTLWriter_m
    use vtkSTLReader_m
    implicit none

    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkUnstructuredGrid) :: grid
    type(vtkDataSetSurfaceFilter) :: boundary
    type(vtkTriangleFilter) :: triangles
    type(vtkPolyData) :: skin, mesh, reopened
    type(vtkSTLWriter) :: writer
    type(vtkSTLReader) :: verify
    character(4096) :: input, output
    logical :: ok

    if (command_argument_count() /= 2) error stop 'Usage: example_vtu_to_stl input.vtu output.stl'
    call get_command_argument(1,input)
    call get_command_argument(2,output)
    call reader%New()
    call reader%SetFileName(trim(input))
    call reader%Update(ok)
    if (.not. ok) error stop 'Cannot read VTU'
    call reader%GetOutput(grid)

    ! Extract the outer faces before splitting polygons into STL triangles.
    call boundary%New()
    call boundary%SetInputData(grid)
    call boundary%Update()
    call boundary%GetOutput(skin)
    call triangles%New()
    call triangles%SetInputData(skin)
    call triangles%Update()
    call triangles%GetOutput(mesh)
    call writer%New()
    call writer%SetFileName(trim(output))
    call writer%SetInputData(mesh)
    call writer%SetFileTypeToBinary()
    if (writer%Write() /= 1) error stop 'Cannot write STL'
    call verify%New()
    call verify%SetFileName(trim(output))
    call verify%Update(ok)
    if (.not. ok) error stop 'Cannot reopen STL'
    call verify%GetOutput(reopened)
    print '(a,i0,a,i0)', 'boundary_faces=',skin%GetNumberOfCells(),' reopened_triangles=',reopened%GetNumberOfCells()

    call reopened%Delete()
    call verify%Delete()
    call writer%Delete()
    call mesh%Delete()
    call triangles%Delete()
    call skin%Delete()
    call boundary%Delete()
    call grid%Delete()
    call reader%Delete()
end program
