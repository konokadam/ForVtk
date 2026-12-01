! ForVtk helper module (not part of the original VTK C++ API).
! Copies VTI/VTR/VTS point coordinates into native Fortran arrays.
! The underlying vtkStructuredExtraction_m remains for compatibility.
module ForVtkStructuredExtraction_m

    use vtkStructuredExtraction_m, only: &
        ForVtkGetStructuredPointsArray => GetStructuredPointsArray

    implicit none
    private

    public :: ForVtkGetStructuredPointsArray

end module ForVtkStructuredExtraction_m
