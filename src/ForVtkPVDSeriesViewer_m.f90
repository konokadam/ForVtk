! ForVtk-specific convenience API, NOT an original VTK class.
! Existing native vtk* class APIs remain unchanged.
module ForVtkPVDSeriesViewer_m
 use, intrinsic :: iso_fortran_env, only: int64
 use, intrinsic :: iso_c_binding, only: c_ptr,c_int,c_char,c_null_char
 use ForVtkPVDCollection_m, only: ForVtkPVDEntry,ForVtkPVDRead
 use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
 use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
 use vtkPointData_m, only: vtkPointData
 use vtkCellData_m, only: vtkCellData
 use vtkDataArray_m, only: vtkDataArray
 use, intrinsic :: iso_c_binding, only: c_associated
 use vtkDataSetMapper_m, only: vtkDataSetMapper
 use vtkActor_m, only: vtkActor
 use vtkRenderer_m, only: vtkRenderer
 use vtkRenderWindow_m, only: vtkRenderWindow
 use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
 use vtkLookupTable_m, only: vtkLookupTable
 use vtkScalarBarActor_m, only: vtkScalarBarActor
 implicit none
 private
 public :: ForVtkPVDSeriesViewer
 type :: ForVtkPVDSeriesViewer
   character(1024) :: file = ''
   character(128) :: association = 'PointData'
   character(128) :: array = 'Temperature'
 contains
   procedure :: Run => viewer_run
   procedure :: Validate => viewer_validate
 end type
contains
 ! Nonfatal input preflight; no rendering objects are created here.
 subroutine viewer_validate(self,status,message)
   class(ForVtkPVDSeriesViewer), intent(in) :: self
   integer, intent(out) :: status
   character(*), intent(out) :: message
   type(ForVtkPVDEntry), allocatable :: items(:)
   integer :: ierr,i,slash
   character(1024) :: folder,path
   logical :: exists, read_ok
   type(vtkXMLUnstructuredGridReader) :: check_reader
   type(vtkUnstructuredGrid) :: check_grid
   type(vtkPointData) :: check_pd
   type(vtkCellData) :: check_cd
   type(vtkDataArray) :: check_array
   status=0
   message='OK'
   if(len_trim(self%file)==0) then
     status=1
     message='PVD filename is empty'
     return
   endif
   if(trim(self%association)/='PointData'.and.trim(self%association)/='CellData') then
     status=2
     message='Association must be PointData or CellData'
     return
   endif
   if(len_trim(self%array)==0) then
     status=3
     message='Scalar array name is empty'
     return
   endif
   inquire(file=trim(self%file),exist=exists)
   if(.not.exists) then
     status=4
     message='PVD file does not exist'
     return
   endif
   call ForVtkPVDRead(trim(self%file),items,ierr)
   if(ierr/=0) then
     status=5
     message='Cannot parse PVD collection'
     return
   endif
   if(.not.allocated(items)) then
     status=6
     message='PVD collection has no entries'
     return
   endif
   if(size(items)<2) then
     status=6
     message='PVD collection requires at least two entries'
     return
   endif
   slash=max(index(trim(self%file),'/',back=.true.),index(trim(self%file),achar(92),back=.true.))
   folder=''
   if(slash>0) folder=self%file(:slash)
   do i=1,size(items)
     if(items(i)%part/=0) then
       status=7
       message='Only single-part PVD time steps are supported'
       return
     endif
     path=trim(items(i)%file)
     if(len_trim(path)==0) then
       status=8
       message='PVD entry has empty VTU filename'
       return
     endif
     if(index(path,':')==0.and.path(1:1)/='/'.and.path(1:1)/=achar(92)) &
       path=trim(folder)//trim(path)
     inquire(file=trim(path),exist=exists)
     if(.not.exists) then
       status=9
       write(message,'(a,i0)') 'Referenced VTU missing at step ',i
       return
     endif
     ! Stage14K12 reader preflight: verify every referenced VTU.
     call check_reader%New()
     call check_reader%SetFileName(trim(path))
     call check_reader%Update(read_ok)
     if(.not.read_ok) then
       call check_reader%Delete()
       status=10
       write(message,'(a,i0)') 'VTU read failed at step ',i
       return
     endif
     call check_reader%GetOutput(check_grid)
     if(check_grid%GetNumberOfPoints()<=0_int64) then
       ! Malformed arrays may cause VTK to return an empty output grid.
       if(vtu_declares_positive_points(trim(path))) then
         status=10
         write(message,'(a,i0)') 'VTU read produced no points at step ',i
       else
         status=11
         write(message,'(a,i0)') 'VTU has no points at step ',i
       endif
       call check_reader%Delete()
       return
     endif
      ! Stage14K13: validate the selected numeric scalar at every time step.
      ! GetArray is a native-style OOP wrapper; no new procedural API.
      if(trim(self%association)=='PointData') then
        call check_grid%GetPointData(check_pd)
        call check_pd%GetArray(trim(self%array),check_array)
      else
        call check_grid%GetCellData(check_cd)
        call check_cd%GetArray(trim(self%array),check_array)
      endif
      if(.not.c_associated(check_array%GetInternalHandle())) then
        call check_reader%Delete()
        status=12
        write(message,'(a,a,a,i0)') 'Scalar array ',trim(self%array),' missing at step ',i
        return
      endif
      if(check_array%GetNumberOfComponents()/=1) then
        call check_reader%Delete()
        status=13
        write(message,'(a,a,a,i0)') 'Scalar array ',trim(self%array),' is not single-component at step ',i
        return
      endif
      if(trim(self%association)=='PointData') then
        if(check_array%GetNumberOfTuples()/=check_grid%GetNumberOfPoints()) then
          call check_reader%Delete()
          status=14
          write(message,'(a,i0)') 'PointData tuple count mismatch at step ',i
          return
        endif
      else
        if(check_array%GetNumberOfTuples()/=check_grid%GetNumberOfCells()) then
          call check_reader%Delete()
          status=14
          write(message,'(a,i0)') 'CellData tuple count mismatch at step ',i
          return
        endif
      endif
      call check_reader%Delete()
   enddo
 end subroutine viewer_validate
 ! ForVtk diagnostic helper: distinguish declared nonempty VTU from empty grid.
 logical function vtu_declares_positive_points(filename) result(positive)
   character(*), intent(in) :: filename
   character(4096) :: line
   integer :: unit,ios,k,j,n,lines
   positive=.false.
   open(newunit=unit,file=filename,status='old',action='read',iostat=ios)
   if(ios/=0) return
   do lines=1,200
     read(unit,'(a)',iostat=ios) line
     if(ios/=0) exit
     k=index(line,'NumberOfPoints=')
     if(k==0) cycle
     k=k+len('NumberOfPoints=')
     if(k>len_trim(line)) exit
     if(line(k:k)/=achar(34).and.line(k:k)/=achar(39)) exit
     j=index(line(k+1:),line(k:k))
     if(j<=1) exit
     read(line(k+1:k+j-1),*,iostat=ios) n
     if(ios==0) positive=n>0
     exit
   enddo
   close(unit)
 end function vtu_declares_positive_points
 subroutine viewer_run(self,status,message)
   class(ForVtkPVDSeriesViewer), intent(in) :: self
   integer, optional, intent(out) :: status
   character(*), optional, intent(out) :: message
   integer :: check_status
   character(256) :: check_message
   call self%Validate(check_status,check_message)
   if(present(status)) status=check_status
   if(present(message)) message=trim(check_message)
   if(check_status/=0) then
     if(.not.present(status)) then
       print '(a,i0,2a)', 'ForVtkPVDSeriesViewer preflight error ',check_status,': ',trim(check_message)
     endif
     return
   endif
   call run_series_internal(trim(self%file),trim(self%association),trim(self%array))
 end subroutine viewer_run
 subroutine run_series_internal(pvd_arg,association_arg,array_arg)
   character(*),intent(in) :: pvd_arg,association_arg,array_arg
 type(ForVtkPVDEntry),allocatable :: entries(:)
 type(vtkXMLUnstructuredGridReader) :: reader
 type(vtkUnstructuredGrid) :: grid
 type(vtkDataSetMapper) :: mapper
 type(vtkActor) :: actor
 type(vtkRenderer) :: renderer
 type(vtkRenderWindow) :: window
 type(vtkRenderWindowInteractor) :: interactor
 type(vtkLookupTable) :: lut
 type(vtkScalarBarActor) :: bar
 character(1024) :: pvd,filepath,folder,manifest
 character(64) :: timebuf
 character(128) :: array_name,association
 integer :: i,ierr,u,slash,stat
 logical :: ok,exists
 interface
   function enable_series(iren,mapper,bar,manifest_path,association,array_name) bind(c,name='fv_stage14k7_enable_scalar_series') result(status)
     import c_ptr,c_int,c_char
     type(c_ptr),value :: iren,mapper,bar
     character(c_char),intent(in) :: association(*),array_name(*)
     character(c_char),intent(in) :: manifest_path(*)
     integer(c_int) :: status
   end function
 end interface
 association=association_arg
 array_name=array_arg
 if(trim(association)/='PointData'.and.trim(association)/='CellData') error stop 'INVALID ASSOCIATION'
 pvd=pvd_arg
 call ForVtkPVDRead(trim(pvd),entries,ierr)
 if(ierr/=0.or.size(entries)<2) error stop 'STAGE14K7 PVD READ / AT LEAST TWO ENTRIES REQUIRED'
 slash=max(index(trim(pvd),'/',back=.true.),index(trim(pvd),achar(92),back=.true.))
 folder=''
 if(slash>0) folder=pvd(:slash)
 manifest='stage14k7_series_manifest.tsv'
 open(newunit=u,file=trim(manifest),status='replace',action='write',iostat=ierr)
 if(ierr/=0) error stop 'STAGE14K7 MANIFEST OPEN FAILED'
 do i=1,size(entries)
   if(entries(i)%part/=0) error stop 'STAGE14K7 SUPPORTS SINGLE PART PER TIME STEP'
   filepath=trim(entries(i)%file)
   if(index(filepath,':')==0.and.filepath(1:1)/='/'.and.filepath(1:1)/=achar(92)) &
       filepath=trim(folder)//trim(filepath)
   inquire(file=trim(filepath),exist=exists)
   if(.not.exists) error stop 'STAGE14K7 REFERENCED VTU MISSING'
   write(timebuf,'(es24.16e3)') entries(i)%timestep
   write(u,'(a)',iostat=ierr) trim(adjustl(timebuf))//achar(9)//trim(filepath)
   if(ierr/=0) error stop 'STAGE14K7 MANIFEST WRITE FAILED'
 enddo
 close(u)
 call reader%New()
 filepath=trim(entries(1)%file)
 if(index(filepath,':')==0.and.filepath(1:1)/='/'.and.filepath(1:1)/=achar(92)) &
     filepath=trim(folder)//trim(filepath)
 call reader%SetFileName(trim(filepath))
 call reader%Update(ok)
 if(.not.ok) error stop 'STAGE14K7 FIRST VTU READ FAILED'
 call reader%GetOutput(grid)
 if(grid%GetNumberOfPoints()<=0_int64) error stop 'STAGE14K7 EMPTY VTU'
 call mapper%New()
 call mapper%SetInputData(grid)
 call mapper%ScalarVisibilityOn()
 ! ForVtk Stage14K7 helper configures selected association and global range in C++.
 call lut%New()
 call lut%SetRange(0.0d0,1.0d0)
 call lut%Build()
 call mapper%SetLookupTable(lut)
 call bar%New()
 call bar%SetLookupTable(lut)
 call bar%SetTitle(trim(array_name))
 call bar%SetNumberOfLabels(5)
 call actor%New()
 call actor%SetMapper(mapper)
 call renderer%New()
 call renderer%AddActor(actor)
 call renderer%AddActor2D(bar)
 call renderer%SetBackground(0.12d0,0.16d0,0.22d0)
 call renderer%ResetCamera()
 call window%New()
 call window%SetSize(1000,750)
 call window%SetWindowName('ForVtk PVD Series - Left/Right Home/End')
 call window%SetOffScreenRendering(.false.)
 call window%AddRenderer(renderer)
 call interactor%New()
 call interactor%SetRenderWindow(window)
 stat=enable_series(interactor%GetInternalHandle(),mapper%GetInternalHandle(), &
      bar%GetInternalHandle(),trim(manifest)//c_null_char, &
      trim(association)//c_null_char,trim(array_name)//c_null_char)
 if(stat/=1) error stop 'STAGE14K7 SERIES INSTALL FAILED'
 print '(a,i0)', 'STAGE14K7 SERIES COUNT=',size(entries)
 print '(a)', 'Left/Right: previous/next; Home/End: first/last; close window to exit.'
 call interactor%Initialize()
 call window%Render()
 call interactor%Start()
 call interactor%Delete()
 call window%Delete()
 call renderer%Delete()
 call bar%Delete()
 call actor%Delete()
 call mapper%Delete()
 call lut%Delete()
 call reader%Delete()
 print '(a)', 'STAGE14K7 PVD SERIES GUI COMPLETED'
 end subroutine run_series_internal
end module ForVtkPVDSeriesViewer_m
