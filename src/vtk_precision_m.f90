module vtk_precision_m

    use, intrinsic :: iso_fortran_env, only: real32, real64, real128, int32, int64

    implicit none
    private

    public :: rp, ip, id

    ! Select the working real precision (rebuild the Fortran library after changes).
    ! integer, parameter :: rp = real32
    integer, parameter :: rp = real64
    ! integer, parameter :: rp = real128

    integer, parameter :: ip = int32
    integer, parameter :: id = int64

end module vtk_precision_m
