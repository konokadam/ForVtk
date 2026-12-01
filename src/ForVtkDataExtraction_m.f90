! ForVtk helper module (not part of the original VTK C++ API).
! Exposes convenient extraction of VTK coordinates, topology and data arrays
! into native Fortran allocatable arrays. Native VTK methods remain available.
!
! This is a compatibility-preserving public naming layer: implementations
! currently reside in vtkDataExtraction_m and are NOT duplicated here.
module ForVtkDataExtraction_m

    use vtkDataExtraction_m, only: &
        ForVtkGetPointsArray => GetPointsArray, &
        ForVtkGetValuesArray => GetValuesArray, &
        ForVtkGetScalarArray => GetScalarArray, &
        ForVtkGetPolyDataTopology => GetPolyDataTopology, &
        ForVtkGetUnstructuredGridTopology => GetUnstructuredGridTopology

    implicit none
    private

    public :: ForVtkGetPointsArray
    public :: ForVtkGetValuesArray
    public :: ForVtkGetScalarArray
    public :: ForVtkGetPolyDataTopology
    public :: ForVtkGetUnstructuredGridTopology

end module ForVtkDataExtraction_m
