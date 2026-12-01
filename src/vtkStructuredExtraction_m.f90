module vtkStructuredExtraction_m

    use, intrinsic :: iso_c_binding, only: c_ptr, c_int, c_long_long, c_double
    use vtk_precision_m, only: rp, id
    use vtk_structured_common_m, only: vtkStructuredBase

    implicit none
    private

    public :: GetStructuredPointsArray

    interface
        integer(c_int) function c_struct_get_point(handle, kind, index, xyz) &
                bind(c, name='ForVtkStructuredData_GetPoint')
            import :: c_ptr, c_int, c_long_long, c_double
            type(c_ptr), value :: handle
            integer(c_int), value :: kind
            integer(c_long_long), value :: index
            real(c_double), intent(out) :: xyz(3)
        end function
    end interface

contains

    subroutine GetStructuredPointsArray(dataset, coordinates)
        class(vtkStructuredBase), intent(in) :: dataset
        real(rp), allocatable, intent(out) :: coordinates(:,:)

        integer(id) :: i, n
        integer(c_int) :: status
        real(c_double) :: xyz(3)

        n = int(dataset%GetNumberOfPoints(), id)
        if (n < 0_id) error stop 'GetStructuredPointsArray: invalid dataset'

        allocate(coordinates(3, n))

        do i = 0_id, n - 1_id
            status = c_struct_get_point(dataset%GetInternalHandle(), dataset%kind, &
                                        int(i, c_long_long), xyz)
            if (status /= 1_c_int) error stop 'GetStructuredPointsArray: GetPoint failed'
            coordinates(:, i + 1_id) = real(xyz, rp)
        end do
    end subroutine

end module
