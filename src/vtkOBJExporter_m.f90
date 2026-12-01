module vtkOBJExporter_m
use iso_c_binding, only: c_associated,c_null_char
use vtkObjectHandle_m
use vtkPolyData_m, only: vtkPolyData
use vtk_obj_export_abi_m
implicit none
private
public :: vtkOBJExporter
! This is a VTK-style facade with a for_SetInputData convenience helper.
! The native vtkOBJExporter API instead accepts vtkRenderWindow.
type,extends(vtkObjectHandle) :: vtkOBJExporter
contains
 procedure :: New => exporter_new
 procedure :: SetFilePrefix => exporter_prefix
 procedure :: for_SetInputData => exporter_input
 procedure :: Write => exporter_write
end type
contains
subroutine exporter_new(this)
 class(vtkOBJExporter),intent(inout) :: this
 call this%AdoptInternalHandle(obj_export_new())
end subroutine
subroutine exporter_prefix(this,s)
 class(vtkOBJExporter),intent(inout) :: this
 character(*),intent(in) :: s
 if(c_associated(this%GetInternalHandle())) call obj_export_prefix(this%GetInternalHandle(),trim(s)//c_null_char)
end subroutine
subroutine exporter_input(this,g,ok)
 class(vtkOBJExporter),intent(inout) :: this
 type(vtkPolyData),intent(in) :: g
 logical,intent(out) :: ok
 ok=.false.
 if(c_associated(this%GetInternalHandle()).and.c_associated(g%GetInternalHandle())) &
  ok=obj_export_input(this%GetInternalHandle(),g%GetInternalHandle())==1
end subroutine
subroutine exporter_write(this,ok)
 class(vtkOBJExporter),intent(inout) :: this
 logical,intent(out) :: ok
 ok=.false.
 if(c_associated(this%GetInternalHandle())) ok=obj_export_write(this%GetInternalHandle())==1
end subroutine
end module
