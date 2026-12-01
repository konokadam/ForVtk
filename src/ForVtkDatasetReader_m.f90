! ForVtk-specific convenience helper; not a native VTK API.
! Owns no VTK objects: the caller retains responsibility for Delete().
module ForVtk_dataset_reader_m
 use iso_fortran_env, only: int64
 use ForVtk_file_format_m, only: ForVtk_detect_file_format, ForVtk_FORMAT_VTU, ForVtk_FORMAT_VTP
 use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
 use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
 use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
 use vtkPolyData_m, only: vtkPolyData
 use vtkPointData_m, only: vtkPointData
 use vtkCellData_m, only: vtkCellData
 implicit none
 private
 public :: ForVtk_read_dataset
contains
 subroutine ForVtk_read_dataset(filename,reader,ureader,grid,ugrid,pd,cd,is_vtu,ok)
  character(*),intent(in) :: filename
  type(vtkXMLPolyDataReader),intent(inout) :: reader
  type(vtkXMLUnstructuredGridReader),intent(inout) :: ureader
  type(vtkPolyData),intent(inout) :: grid
  type(vtkUnstructuredGrid),intent(inout) :: ugrid
  type(vtkPointData),intent(inout) :: pd
  type(vtkCellData),intent(inout) :: cd
  logical,intent(out) :: is_vtu,ok
  logical :: updated
  ok=.false.
  is_vtu=.false.
  select case(ForVtk_detect_file_format(filename))
  case(ForVtk_FORMAT_VTU)
   is_vtu=.true.
   call ureader%New()
   call ureader%SetFileName(filename)
   call ureader%Update(updated)
   if(.not.updated) return
   call ureader%GetOutput(ugrid)
   print *, 'VTU FILE=',trim(filename)
   print *, 'VTU POINTS=',ugrid%GetNumberOfPoints(),' CELLS=',ugrid%GetNumberOfCells()
   if(ugrid%GetNumberOfPoints()<1_int64.or.ugrid%GetNumberOfCells()<1_int64) return
   call ugrid%GetPointData(pd)
   call ugrid%GetCellData(cd)
  case(ForVtk_FORMAT_VTP)
   call reader%New()
   call reader%SetFileName(filename)
   call reader%Update(updated)
   if(.not.updated) return
   call reader%GetOutput(grid)
   print *, 'VTP FILE=',trim(filename)
   print *, 'VTP POINTS=',grid%GetNumberOfPoints(),' CELLS=',grid%GetNumberOfCells()
   if(grid%GetNumberOfPoints()<1_int64.or.grid%GetNumberOfCells()<1_int64) return
   call grid%GetPointData(pd)
   call grid%GetCellData(cd)
  case default
   return
  end select
  ok=.true.
 end subroutine
end module
