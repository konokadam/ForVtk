! ForVtk-specific helper, NOT a native VTK class/API.
! PVD collection metadata read/write (not dataset payload I/O).
module ForVtkPVDCollection_m
  use vtk_precision_m, only: rp
  implicit none
  private
  integer, parameter :: path_len=1024
  type, public :: ForVtkPVDEntry
    real(rp) :: timestep = 0.0_rp
    integer :: part=0
    character(path_len) :: file=''
    character(128) :: group=''
  end type
  public :: ForVtkPVDWrite, ForVtkPVDRead
contains
  subroutine ForVtkPVDWrite(filename, entries, ierr)
    character(*), intent(in) :: filename
    type(ForVtkPVDEntry), intent(in) :: entries(:)
    integer, intent(out) :: ierr
    integer :: u, ios, i
    character(64) :: ts, part
    ierr=0
    open(newunit=u,file=filename,status='replace',action='write',iostat=ios)
    if (ios/=0) then
      ierr=ios; return
    endif
    write(u,'(a)',iostat=ios) '<?xml version="1.0"?>', &
      '<VTKFile type="Collection" version="0.1" byte_order="LittleEndian">', '  <Collection>'
    if (ios/=0) goto 900
    do i=1,size(entries)
      if (index(trim(entries(i)%file),'"')/=0 .or. index(trim(entries(i)%file),'&')/=0 .or. &
          index(trim(entries(i)%group),'"')/=0 .or. index(trim(entries(i)%group),'&')/=0) then
        ierr=1001; goto 900
      endif
      write(ts,'(es24.16e3)') entries(i)%timestep
      write(part,'(i0)') entries(i)%part
      write(u,'(a)',iostat=ios) '    <DataSet timestep="'//trim(adjustl(ts))// &
        '" group="'//trim(entries(i)%group)//'" part="'//trim(part)// &
        '" file="'//trim(entries(i)%file)//'"/>'
      if (ios/=0) goto 900
    enddo
    write(u,'(a)',iostat=ios) '  </Collection>', '</VTKFile>'
900 continue
    if (ios/=0 .and. ierr==0) ierr=ios
    close(u,iostat=ios)
    if (ios/=0 .and. ierr==0) ierr=ios
  end subroutine

  subroutine ForVtkPVDRead(filename, entries, ierr)
    character(*), intent(in) :: filename
    type(ForVtkPVDEntry), allocatable, intent(out) :: entries(:)
    integer, intent(out) :: ierr
    character(4096) :: line
    character(1024) :: val
    integer :: u, ios, count, i, stat
    logical :: ok, collection
    ierr=0; count=0; collection=.false.
    open(newunit=u,file=filename,status='old',action='read',iostat=ios)
    if (ios/=0) then
      ierr=ios; allocate(entries(0)); return
    endif
    do
      read(u,'(a)',iostat=ios) line
      if (ios<0) exit
      if (ios/=0) goto 800
      if (index(line,'<VTKFile')>0 .and. index(line,'type="Collection"')>0) collection=.true.
      if (index(line,'<DataSet ')>0) count=count+1
    enddo
    if (.not.collection) then
      ierr=1002; goto 800
    endif
    rewind(u)
    allocate(entries(count)); i=0
    do
      read(u,'(a)',iostat=ios) line
      if (ios<0) exit
      if (ios/=0) goto 800
      if (index(line,'<DataSet ')==0) cycle
      i=i+1
      call attribute(line,'file',val,ok)
      if (.not.ok .or. len_trim(val)==0) then
        ierr=1003; goto 800
      endif
      entries(i)%file=val
      call attribute(line,'timestep',val,ok)
      if (.not.ok) then
        ierr=1004; goto 800
      endif
      read(val,*,iostat=stat) entries(i)%timestep
      if (stat/=0) then
        ierr=1005; goto 800
      endif
      call attribute(line,'part',val,ok)
      if (ok) then
        read(val,*,iostat=stat) entries(i)%part
        if (stat/=0) then
          ierr=1006; goto 800
        endif
      endif
      call attribute(line,'group',val,ok)
      if (ok) entries(i)%group=val
    enddo
800 continue
    if (ios>0 .and. ierr==0) ierr=ios
    close(u)
    if (.not.allocated(entries)) allocate(entries(0))
  end subroutine

  subroutine attribute(line,key,val,found)
    character(*),intent(in) :: line,key
    character(*),intent(out) :: val
    logical,intent(out) :: found
    integer :: p,q,start
    val=''; found=.false.
    p=index(line,trim(key)//'="')
    if (p==0) return
    start=p+len_trim(key)+2
    q=index(line(start:),'"')
    if (q==0) return
    if (q-1>len(val)) return
    val=line(start:start+q-2)
    found=.true.
  end subroutine
end module
