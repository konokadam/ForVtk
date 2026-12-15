program test_mesh_quality_mixed
    use vtk_precision_m, only: rp, ip, id
    use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkCellData_m, only: vtkCellData
    use vtkDataArray_m, only: vtkDataArray
    use vtkMeshQuality_m, only: vtkMeshQuality
    implicit none

    type(vtkXMLUnstructuredGridReader) :: reader
    type(vtkUnstructuredGrid) :: grid, output
    type(vtkMeshQuality) :: quality
    real(rp), parameter :: skew = 1._rp / sqrt(2._rp)
    character(4096) :: path
    logical :: ok

    call get_command_argument(1, path)
    call reader%New()
    call reader%SetFileName(trim(path))
    call reader%Update(ok)
    if (.not. ok) error stop 'Read quality cells'
    call reader%GetOutput(grid)
    call reader%Delete()

    call quality%New()
    call quality%SetInputData(grid)
    call grid%Delete()
    call quality%SaveCellQualityOff()
    if (quality%GetSaveCellQuality()) error stop 'Save off'
    call quality%SaveCellQualityOn()
    if (.not. quality%GetSaveCellQuality()) error stop 'Save on'

    ! Both volume elements have reversed node order. Keep their metric
    ! fixed while changing the triangle and quad measures independently.
    call quality%SetHexQualityMeasureToScaledJacobian()
    call quality%SetTetQualityMeasureToScaledJacobian()

    call quality%SetTriangleQualityMeasureToArea()
    call quality%SetQuadQualityMeasureToArea()
    call evaluate([0.5_rp, 2._rp, 1._rp, -1._rp, -skew])

    call quality%SetTriangleQualityMeasureToAspectRatio()
    call quality%SetQuadQualityMeasureToAspectRatio()
    call evaluate([1.3938468501173515_rp, 1.5_rp, 1._rp+skew, -1._rp, -skew])

    call quality%SetTriangleQualityMeasureToEquiangleSkew()
    call quality%SetQuadQualityMeasureToSkew()
    call evaluate([0.25_rp, 0._rp, skew, -1._rp, -skew])
    call quality%Delete()
    print *, 'QUALITY02_PASS triangle=1 quads=2 inverted_hex=1 inverted_tet=1 checks=15'

contains
    subroutine evaluate(expected)
        real(rp), intent(in) :: expected(5)

        call quality%Update()
        call quality%GetOutput(output)
        call check_values(expected)
        call output%Delete()
    end subroutine

    subroutine check_values(expected)
        real(rp), intent(in) :: expected(5)
        type(vtkCellData) :: cells
        type(vtkDataArray) :: field
        real(rp) :: actual
        integer(id) :: i

        if (output%GetNumberOfCells() /= 5_id) error stop 'Cell count'
        call output%GetCellData(cells)
        call cells%GetArray('Quality', field)
        if (field%GetNumberOfTuples() /= 5_id) error stop 'Quality tuples'
        if (field%GetNumberOfComponents() /= 1) error stop 'Quality components'
        do i = 0_id, 4_id
            actual = field%GetComponent(i, 0_ip)
            if (.not. (abs(actual-expected(i+1)) <= max(1.e-12_rp, 32*epsilon(1._rp)))) then
                print *, 'Cell, actual, expected', i, actual, expected(i+1)
                error stop 'Quality mismatch'
            end if
        end do
        call field%Delete()
        call cells%Delete()
    end subroutine
end program
