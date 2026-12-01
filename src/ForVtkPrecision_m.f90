! ForVtk helper module (not part of the original VTK C++ API).
! Provides a ForVtk-namespaced import path for the project's precision kinds.
! Legacy vtk_precision_m remains available for backward compatibility.
module ForVtkPrecision_m

    use vtk_precision_m, only: rp, ip, id

    implicit none
    private

    public :: rp, ip, id

end module ForVtkPrecision_m
