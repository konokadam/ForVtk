program test_pvd_precision
    use vtk_precision_m, only: rp
    use ForVtkPVDCollection_m, only: ForVtkPVDEntry, ForVtkPVDWrite, ForVtkPVDRead
    implicit none

    type(ForVtkPVDEntry) :: entries(3)
    type(ForVtkPVDEntry), allocatable :: loaded(:)
    character(*), parameter :: filename = 'test_pvd_precision.pvd'
    integer :: ierr, unit

    if (kind(entries(1)%timestep) /= rp) error stop 'PVD timestep kind'
    if (any(entries%timestep /= 0.0_rp)) error stop 'PVD default timestep'

    entries%timestep = [-0.125_rp, 0.0_rp, 1.234567890123456_rp]
    entries%file = 'sample.vtu'
    entries%part = [0, 1, 2]
    entries%group = 'mesh'

    call ForVtkPVDWrite(filename, entries, ierr)
    if (ierr /= 0) error stop 'PVD write'
    call ForVtkPVDRead(filename, loaded, ierr)
    if (ierr /= 0) error stop 'PVD read'
    if (size(loaded) /= size(entries)) error stop 'PVD entry count'
    if (any(abs(loaded%timestep - entries%timestep) > &
            4.0_rp * epsilon(1.0_rp))) error stop 'PVD timestep roundtrip'
    if (any(loaded%part /= entries%part)) error stop 'PVD part'
    if (any(loaded%file /= entries%file)) error stop 'PVD file'
    if (any(loaded%group /= entries%group)) error stop 'PVD group'

    open(newunit=unit, file=filename, status='old')
    close(unit, status='delete')
    print *, 'PVD precision roundtrip passed.'
end program test_pvd_precision
