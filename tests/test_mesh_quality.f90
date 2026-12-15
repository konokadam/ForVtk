program test_mesh_quality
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

    ! Unit cube, sheared cube of equal volume, right tetrahedron.
    call quality%SetHexQualityMeasureToVolume()
    call quality%SetTetQualityMeasureToVolume()
    call quality%Update()
    call quality%GetOutput(output)
    call check_values([1._rp, 1._rp, 1._rp / 6._rp])
    call output%Delete()

    call quality%SetHexQualityMeasureToScaledJacobian()
    call quality%SetTetQualityMeasureToScaledJacobian()
    call quality%Update()
    call quality%GetOutput(output)
    call quality%Delete()
    call check_values([1._rp, skew, skew])
    call output%Delete()
    print *, 'QUALITY01_PASS hex=2 tet=1 volume=1 scaled_jacobian=1 retained=1'

contains
    subroutine check_values(expected)
        real(rp), intent(in) :: expected(3)
        type(vtkCellData) :: cells
        type(vtkDataArray) :: field
        real(rp) :: actual
        integer(id) :: i

        if (output%GetNumberOfCells() /= 3_id) error stop 'Cell count'
        call output%GetCellData(cells)
        call cells%GetArray('Quality', field)
        if (field%GetNumberOfTuples() /= 3_id) error stop 'Quality tuples'
        if (field%GetNumberOfComponents() /= 1) error stop 'Quality components'
        do i = 0_id, 2_id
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
