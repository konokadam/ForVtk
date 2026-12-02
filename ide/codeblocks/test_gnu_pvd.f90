program test_gnu_pvd
    use ForVtkPVDCollection_m
    implicit none

    type(ForVtkPVDEntry) :: original(2)
    type(ForVtkPVDEntry), allocatable :: restored(:)
    integer :: ierr, i

    original(1)%timestep = 0.0d0
    original(1)%file = 'first.vtu'
    original(1)%group = 'mesh'
    original(2)%timestep = 1.25d0
    original(2)%part = 1
    original(2)%file = 'second.vtu'
    original(2)%group = 'mesh'

    call ForVtkPVDWrite('gnu_pvd_probe.pvd', original, ierr)
    if (ierr /= 0) stop 1
    call ForVtkPVDRead('gnu_pvd_probe.pvd', restored, ierr)
    if (ierr /= 0) stop 2
    if (.not. allocated(restored)) stop 3
    if (size(restored) /= size(original)) stop 4

    do i = 1, size(original)
        if (abs(restored(i)%timestep - original(i)%timestep) > 1.0d-12) stop 5
        if (restored(i)%part /= original(i)%part) stop 6
        if (restored(i)%file /= original(i)%file) stop 7
        if (restored(i)%group /= original(i)%group) stop 8
    end do

    print '(a,i0)', 'FORVTK_GNU_PVD_PASS ENTRIES=', size(restored)
end program test_gnu_pvd
