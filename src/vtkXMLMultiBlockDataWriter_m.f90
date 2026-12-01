module vtkXMLMultiBlockDataWriter_m
use vtkObjectHandle_m, only: vtkObjectHandle
use vtk_multiblock_abi_m
use iso_c_binding, only: c_ptr,c_int,c_long_long,c_char,c_null_char,c_associated,c_null_ptr
use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
implicit none
private
public :: vtkXMLMultiBlockDataWriter
type, extends(vtkObjectHandle) :: vtkXMLMultiBlockDataWriter
contains
 procedure :: New => mw_new
 procedure :: SetFileName => mw_file
 procedure :: SetInputData => mw_input
 procedure :: Write => mw_write
end type
contains
subroutine mw_new(this)
class(vtkXMLMultiBlockDataWriter),intent(inout)::this
call this%AdoptInternalHandle(c_mw_new())
end subroutine
subroutine mw_file(this,name)
class(vtkXMLMultiBlockDataWriter),intent(inout)::this
character(*),intent(in)::name
if(c_associated(this%GetInternalHandle()))call c_mw_file(this%GetInternalHandle(),trim(name)//c_null_char)
end subroutine
subroutine mw_input(this,block)
class(vtkXMLMultiBlockDataWriter),intent(inout)::this
type(vtkMultiBlockDataSet),intent(in)::block
if(c_associated(this%GetInternalHandle()))call c_mw_input(this%GetInternalHandle(),block%GetInternalHandle())
end subroutine
function mw_write(this) result(ok)
class(vtkXMLMultiBlockDataWriter),intent(inout)::this
integer(c_int)::ok
ok=0
if(c_associated(this%GetInternalHandle()))ok=c_mw_write(this%GetInternalHandle())
end function
end module vtkXMLMultiBlockDataWriter_m
