program test_assignment_hierarchy
    use iso_c_binding, only: c_int, c_long_long
    use vtkPolyData_m, only: vtkPolyData
    use vtkImageData_m, only: vtkImageData
    use vtkRectilinearGrid_m, only: vtkRectilinearGrid
    use vtkStructuredGrid_m, only: vtkStructuredGrid
    use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
    implicit none

    call check_polydata()
    call check_image()
    call check_rectilinear()
    call check_structured()
    call check_multiblock()

    print '(A)', 'RC4_ASSIGNMENT_HIERARCHY_PASS'

contains

    subroutine check_polydata()
        type(vtkPolyData) :: source, copy

        call source%New()
        copy = source
        call source%Delete()
        if (copy%GetNumberOfPoints() /= 0_c_long_long) error stop 11
        call copy%Delete()
        print '(A)', 'RC4_HIERARCHY_POLYDATA_PASS'
    end subroutine

    subroutine check_image()
        type(vtkImageData) :: source, copy
        integer(c_int) :: dimensions(3)

        call source%New()
        call source%SetDimensions([3_c_int, 4_c_int, 2_c_int])
        copy = source
        call source%Delete()
        call copy%GetDimensions(dimensions)
        if (any(dimensions /= [3_c_int, 4_c_int, 2_c_int])) error stop 21
        if (copy%GetNumberOfPoints() /= 24_c_long_long) error stop 22
        call copy%Delete()
        print '(A)', 'RC4_HIERARCHY_IMAGE_PASS'
    end subroutine

    subroutine check_rectilinear()
        type(vtkRectilinearGrid) :: source, copy
        integer(c_int) :: dimensions(3)

        call source%New()
        call source%SetDimensions([3_c_int, 2_c_int, 2_c_int])
        copy = source
        call source%Delete()
        call copy%GetDimensions(dimensions)
        if (any(dimensions /= [3_c_int, 2_c_int, 2_c_int])) error stop 31
        call copy%Delete()
        print '(A)', 'RC4_HIERARCHY_RECTILINEAR_PASS'
    end subroutine

    subroutine check_structured()
        type(vtkStructuredGrid) :: source, copy
        integer(c_int) :: dimensions(3)

        call source%New()
        call source%SetDimensions([2_c_int, 3_c_int, 2_c_int])
        copy = source
        call source%Delete()
        call copy%GetDimensions(dimensions)
        if (any(dimensions /= [2_c_int, 3_c_int, 2_c_int])) error stop 41
        call copy%Delete()
        print '(A)', 'RC4_HIERARCHY_STRUCTURED_PASS'
    end subroutine

    subroutine check_multiblock()
        type(vtkMultiBlockDataSet) :: source, copy

        call source%New()
        call source%SetNumberOfBlocks(2_c_long_long)
        copy = source
        call source%Delete()
        if (copy%GetNumberOfBlocks() /= 2_c_long_long) error stop 51
        call copy%Delete()
        print '(A)', 'RC4_HIERARCHY_MULTIBLOCK_PASS'
    end subroutine

end program test_assignment_hierarchy
