program example_array_metadata
 use vtk_precision_m, only: rp, id
 use vtkDataArray_m, only: vtkDataArray
 use vtkXMLUnstructuredGridReader_m,only:vtkXMLUnstructuredGridReader
 use vtkUnstructuredGrid_m,only:vtkUnstructuredGrid
 use vtkPointData_m,only:vtkPointData
 use vtkCellData_m,only:vtkCellData
 implicit none
 type(vtkXMLUnstructuredGridReader) :: reader
 type(vtkUnstructuredGrid) :: grid
 type(vtkDataArray) :: array
 type(vtkPointData) :: pd
 type(vtkCellData) :: cd
 character(2048) :: filename
 character(:),allocatable :: name
 integer :: ios,i,j,components,status
 integer(id) :: tuples
 real(rp) :: bounds(2)
 logical :: ok
 print *, 'VTU path (Enter for included sample):'
 read(*,'(A)',iostat=ios) filename
 if(ios/=0) error stop 'Could not read filename'
 if(len_trim(filename)==0) filename='examples/tutorials/data/unstructured_grid.vtu'
 call reader%New()
 call reader%SetFileName(trim(filename))
 call reader%Update(ok)
 if(.not.ok) error stop 'VTU read failed'
 call reader%GetOutput(grid)
 if(grid%GetNumberOfPoints()<1_id) error stop 'No mesh points'
 print *, 'FILE=',trim(filename)
 print *, 'POINTS=',grid%GetNumberOfPoints(),' CELLS=',grid%GetNumberOfCells()
 call grid%GetPointData(pd)
 call grid%GetCellData(cd)
 print *, 'POINT DATA ARRAYS=',pd%GetNumberOfArrays()
 do i=0,pd%GetNumberOfArrays()-1
  name=pd%GetArrayName(i)
  print '(A,I0,A,A)', ' POINT[',i,'] ',name
  call pd%GetArray(i,array)
  call show_meta(array,grid%GetNumberOfPoints())
  call array%Delete()
 enddo
 print *, 'CELL DATA ARRAYS=',cd%GetNumberOfArrays()
 do i=0,cd%GetNumberOfArrays()-1
  name=cd%GetArrayName(i)
  print '(A,I0,A,A)', ' CELL[',i,'] ',name
  call cd%GetArray(i,array)
  call show_meta(array,grid%GetNumberOfCells())
  call array%Delete()
 enddo
 print *, 'Array discovery completed successfully.'
 call cd%Delete()
 call pd%Delete()
 call grid%Delete()
 call reader%Delete()
contains
 subroutine show_meta(array, expected)
  type(vtkDataArray), intent(in) :: array
  integer(id), intent(in) :: expected
  integer :: c, ncomp
  integer(id) :: ntuple
  real(rp) :: bounds(2)
  logical :: ok

  ncomp = array%GetNumberOfComponents()
  if (ncomp < 0) then
   print *, '  non-numeric array (no numeric range)'
   return
  endif
  ntuple = array%GetNumberOfTuples()
  print *, '  components=', ncomp, ' tuples=', ntuple
  if (ntuple /= expected) print *, '  WARNING: tuple count differs from mesh entity count'
  do c = 0, ncomp - 1
   call array%GetRange(bounds, c, ok)
   if (.not. ok) error stop 'Component range unavailable'
   print *, '  component ', c, ' range ', bounds
  enddo
  if (ncomp > 1) then
   call array%GetRange(bounds, -1, ok)
   if (ok) print *, '  magnitude range ', bounds
  endif
 end subroutine
end program
