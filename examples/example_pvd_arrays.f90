! ForVtk integration test: two PVD steps, actual geometry and array values.
program example_pvd_arrays
 use, intrinsic :: iso_fortran_env, only: real64, int64
 use ForVtkPVDCollection_m, only: ForVtkPVDEntry, ForVtkPVDRead, ForVtkPVDWrite
 use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
 use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
 use vtkPoints_m, only: vtkPoints
 use vtkPointData_m, only: vtkPointData
 use vtkCellData_m, only: vtkCellData
 use vtkDoubleArray_m, only: vtkDoubleArray
 implicit none
 type(ForVtkPVDEntry) :: entries(2)
 type(ForVtkPVDEntry), allocatable :: loaded(:)
 type(vtkXMLUnstructuredGridReader) :: reader
 type(vtkUnstructuredGrid) :: grid
 type(vtkPoints) :: pts
 type(vtkPointData) :: pd
 type(vtkCellData) :: cd
 type(vtkDoubleArray) :: arr
 character(1024) :: path(2)
 real(real64) :: xyz(3),scalar(1),vec(3),expected
 integer :: i, ierr
 logical :: ok,exists
 if(command_argument_count()/=2) error stop 'USAGE: example_pvd_arrays <step0.vtu> <step1.vtu>'
 do i=1,2
   call get_command_argument(i,path(i))
   inquire(file=trim(path(i)),exist=exists)
   if(.not.exists) error stop 'INPUT FILE MISSING'
   entries(i)%timestep=real(i-1,real64)
   entries(i)%part=0
   entries(i)%file=trim(path(i))
 enddo
 if(trim(path(1))==trim(path(2))) error stop 'NEEDS DISTINCT FILES'
 call ForVtkPVDWrite('pvd_arrays.pvd',entries,ierr)
 if(ierr/=0) error stop 'PVD WRITE'
 call ForVtkPVDRead('pvd_arrays.pvd',loaded,ierr)
 if(ierr/=0) error stop 'PVD READ'
 if(size(loaded)/=2) error stop 'STEP COUNT'
 call reader%New()
 do i=1,2
   if(abs(loaded(i)%timestep-real(i-1,real64))>1.e-12_real64) error stop 'TIME'
   if(trim(loaded(i)%file)/=trim(path(i))) error stop 'FILE PATH'
   call reader%SetFileName(trim(loaded(i)%file))
   call reader%Update(ok)
   if(.not.ok) error stop 'VTU READ'
   call reader%GetOutput(grid)
   if(grid%GetNumberOfPoints()/=3_int64) error stop 'POINT COUNT'
   if(grid%GetNumberOfCells()/=1_int64) error stop 'CELL COUNT'
   call grid%GetPoints(pts)
   call pts%GetPoint(1_int64,xyz,ok)
   if(.not.ok) error stop 'COORD READ'
   if(any(abs(xyz-[1._real64,0._real64,0._real64])>1.e-10_real64)) error stop 'COORD VALUE'
   call grid%GetPointData(pd)
   call pd%GetArray('Temperature',arr)
   if(arr%GetNumberOfComponents()/=1) error stop 'TEMPERATURE COMPONENTS'
   if(arr%GetNumberOfTuples()/=3) error stop 'TEMPERATURE TUPLES'
   call arr%GetTuple(1_int64,scalar,ok)
   if(.not.ok) error stop 'TEMPERATURE READ'
   expected=200._real64
   if(i==2) expected=250._real64
   if(abs(scalar(1)-expected)>1.e-10_real64) error stop 'TEMPERATURE VALUE'
   call pd%GetArray('Velocity',arr)
   if(arr%GetNumberOfComponents()/=3) error stop 'VELOCITY COMPONENTS'
   if(arr%GetNumberOfTuples()/=3) error stop 'VELOCITY TUPLES'
   call arr%GetTuple(2_int64,vec,ok)
   if(.not.ok) error stop 'VELOCITY READ'
   if(any(abs(vec-[7._real64,8._real64,9._real64])>1.e-10_real64)) error stop 'VELOCITY VALUE'
   call grid%GetCellData(cd)
   call cd%GetArray('MaterialId',arr)
   if(arr%GetNumberOfComponents()/=1) error stop 'MATERIAL COMPONENTS'
   if(arr%GetNumberOfTuples()/=1) error stop 'MATERIAL TUPLES'
   call arr%GetTuple(0_int64,scalar,ok)
   if(.not.ok) error stop 'MATERIAL READ'
   if(abs(scalar(1)-5._real64)>1.e-10_real64) error stop 'MATERIAL VALUE'
   print '(a,i0,a,f5.1,a,f7.1)', 'STEP ',i,' time=',loaded(i)%timestep,' Temperature[1]=',expected
 enddo
 print '(a)', 'PVD geometry and array checks completed successfully.'
end program
