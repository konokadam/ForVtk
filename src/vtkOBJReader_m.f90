module vtkOBJReader_m
use iso_c_binding, only: c_associated,c_null_char
use vtkObjectHandle_m
use vtkPolyData_m, only: vtkPolyData
use vtk_obj_abi_m
implicit none
private
public :: vtkOBJReader
type,extends(vtkObjectHandle) :: vtkOBJReader
contains
 procedure :: New => reader_new
 procedure :: SetFileName => reader_file
 procedure :: Update => reader_update
 procedure :: GetOutput => reader_output
end type
contains
subroutine reader_new(this)
 class(vtkOBJReader),intent(inout) :: this
 call this%AdoptInternalHandle(obj_reader_new())
end subroutine
subroutine reader_file(this,s)
 class(vtkOBJReader),intent(inout) :: this
 character(*),intent(in) :: s
 if(c_associated(this%GetInternalHandle())) call obj_reader_file(this%GetInternalHandle(),trim(s)//c_null_char)
end subroutine
subroutine reader_update(this,ok)
 class(vtkOBJReader),intent(inout) :: this
 logical,intent(out) :: ok
 ok=.false.
 if(c_associated(this%GetInternalHandle())) ok=obj_reader_update(this%GetInternalHandle())==1
end subroutine
subroutine reader_output(this,g)
 class(vtkOBJReader),intent(in) :: this
 type(vtkPolyData),intent(inout) :: g
 call g%Delete()
 if(c_associated(this%GetInternalHandle())) call g%AdoptInternalHandle(obj_reader_output(this%GetInternalHandle()))
end subroutine
end module
