module vtkXMLMultiBlockDataReader_m
use vtkObjectHandle_m, only: vtkObjectHandle
use vtk_multiblock_abi_m
use iso_c_binding, only: c_ptr,c_int,c_long_long,c_char,c_null_char,c_associated,c_null_ptr
use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
implicit none
private
public :: vtkXMLMultiBlockDataReader
type, extends(vtkObjectHandle) :: vtkXMLMultiBlockDataReader
contains
 procedure :: New => mr_new
 procedure :: SetFileName => mr_file
 procedure :: Update => mr_update
 procedure :: GetOutput => mr_output
end type
contains
subroutine mr_new(this)
class(vtkXMLMultiBlockDataReader),intent(inout)::this
call this%AdoptInternalHandle(c_mr_new())
end subroutine
subroutine mr_file(this,name)
class(vtkXMLMultiBlockDataReader),intent(inout)::this
character(*),intent(in)::name
if(c_associated(this%GetInternalHandle()))call c_mr_file(this%GetInternalHandle(),trim(name)//c_null_char)
end subroutine
subroutine mr_update(this,ok)
class(vtkXMLMultiBlockDataReader),intent(inout)::this
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle()))ok=c_mr_update(this%GetInternalHandle())==1
end subroutine
subroutine mr_output(this,block)
class(vtkXMLMultiBlockDataReader),intent(in)::this
type(vtkMultiBlockDataSet),intent(inout)::block
call block%Delete()
if(c_associated(this%GetInternalHandle()))call block%AdoptInternalHandle(c_mr_output(this%GetInternalHandle()))
end subroutine
end module vtkXMLMultiBlockDataReader_m
