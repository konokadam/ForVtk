! ForVtk integration test: two PVD steps, actual geometry and array values.
program stage14h_pvd_arrays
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
 if(command_argument_count()/=2) error stop 'USAGE: stage14h_pvd_arrays <rc2c_arrays.vtu> <rc2c_arrays_modified.vtu>'
 do i=1,2
   call get_command_argument(i,path(i))
   inquire(file=trim(path(i)),exist=exists)
   if(.not.exists) error stop 'STAGE14H INPUT FILE MISSING'
   entries(i)%timestep=real(i-1,real64)
   entries(i)%part=0
   entries(i)%file=trim(path(i))
 enddo
 if(trim(path(1))==trim(path(2))) error stop 'STAGE14H NEEDS DISTINCT FILES'
 call ForVtkPVDWrite('stage14h_arrays.pvd',entries,ierr)
 if(ierr/=0) error stop 'STAGE14H PVD WRITE'
 call ForVtkPVDRead('stage14h_arrays.pvd',loaded,ierr)
 if(ierr/=0) error stop 'STAGE14H PVD READ'
 if(size(loaded)/=2) error stop 'STAGE14H STEP COUNT'
 call reader%New()
 do i=1,2
   if(abs(loaded(i)%timestep-real(i-1,real64))>1.e-12_real64) error stop 'STAGE14H TIME'
   if(trim(loaded(i)%file)/=trim(path(i))) error stop 'STAGE14H FILE PATH'
   call reader%SetFileName(trim(loaded(i)%file))
   call reader%Update(ok)
   if(.not.ok) error stop 'STAGE14H VTU READ'
   call reader%GetOutput(grid)
   if(grid%GetNumberOfPoints()/=3_int64) error stop 'STAGE14H POINT COUNT'
   if(grid%GetNumberOfCells()/=1_int64) error stop 'STAGE14H CELL COUNT'
   call grid%GetPoints(pts)
   call pts%GetPoint(1_int64,xyz,ok)
   if(.not.ok) error stop 'STAGE14H COORD READ'
   if(any(abs(xyz-[1._real64,0._real64,0._real64])>1.e-10_real64)) error stop 'STAGE14H COORD VALUE'
   call grid%GetPointData(pd)
   call pd%GetArray('Temperature',arr)
   if(arr%GetNumberOfComponents()/=1) error stop 'STAGE14H TEMPERATURE COMPONENTS'
   if(arr%GetNumberOfTuples()/=3) error stop 'STAGE14H TEMPERATURE TUPLES'
   call arr%GetTuple(1_int64,scalar,ok)
   if(.not.ok) error stop 'STAGE14H TEMPERATURE READ'
   expected=200._real64
   if(i==2) expected=250._real64
   if(abs(scalar(1)-expected)>1.e-10_real64) error stop 'STAGE14H TEMPERATURE VALUE'
   call pd%GetArray('Velocity',arr)
   if(arr%GetNumberOfComponents()/=3) error stop 'STAGE14H VELOCITY COMPONENTS'
   if(arr%GetNumberOfTuples()/=3) error stop 'STAGE14H VELOCITY TUPLES'
   call arr%GetTuple(2_int64,vec,ok)
   if(.not.ok) error stop 'STAGE14H VELOCITY READ'
   if(any(abs(vec-[7._real64,8._real64,9._real64])>1.e-10_real64)) error stop 'STAGE14H VELOCITY VALUE'
   call grid%GetCellData(cd)
   call cd%GetArray('MaterialId',arr)
   if(arr%GetNumberOfComponents()/=1) error stop 'STAGE14H MATERIAL COMPONENTS'
   if(arr%GetNumberOfTuples()/=1) error stop 'STAGE14H MATERIAL TUPLES'
   call arr%GetTuple(0_int64,scalar,ok)
   if(.not.ok) error stop 'STAGE14H MATERIAL READ'
   if(abs(scalar(1)-5._real64)>1.e-10_real64) error stop 'STAGE14H MATERIAL VALUE'
   print '(a,i0,a,f5.1,a,f7.1)', 'STAGE14H STEP ',i,' time=',loaded(i)%timestep,' Temperature[1]=',expected
 enddo
 print '(a)', 'STAGE14H PVD GEOMETRY AND ARRAYS PASS'
end program
