module vtkMultiBlockDataSet_m
use vtk_precision_m, only: ip, id
use vtkObjectHandle_m, only: vtkObjectHandle
use vtk_multiblock_abi_m
use iso_c_binding, only: c_ptr,c_int,c_long_long,c_char,c_null_char,c_associated,c_null_ptr
use vtkImageData_m, only: vtkImageData
use vtkRectilinearGrid_m, only: vtkRectilinearGrid
use vtkStructuredGrid_m, only: vtkStructuredGrid
use vtkPolyData_m, only: vtkPolyData
use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
use vtkDataSet_m, only: vtkDataSet
implicit none
private
public :: vtkMultiBlockDataSet
type, extends(vtkObjectHandle) :: vtkMultiBlockDataSet
contains
 procedure :: New => mb_new
 procedure, private :: mb_resize
 procedure, private :: mb_resize_default
 generic :: SetNumberOfBlocks => mb_resize, mb_resize_default
 procedure :: GetNumberOfBlocks => mb_count
 procedure, private :: mb_set
 procedure, private :: mb_set_default
 generic :: SetBlock => mb_set, mb_set_default
 procedure, private :: mb_get
 procedure, private :: mb_get_default
 generic :: GetBlock => mb_get, mb_get_default
 procedure, private :: mb_type
 procedure, private :: mb_type_default
 generic :: GetBlockType => mb_type, mb_type_default
 procedure, private :: mb_name
 procedure, private :: mb_name_default
 generic :: SetBlockName => mb_name, mb_name_default
 procedure, private :: mb_get_name
 procedure, private :: mb_get_name_default
 generic :: GetBlockName => mb_get_name, mb_get_name_default
end type
contains
subroutine mb_new(this)
class(vtkMultiBlockDataSet),intent(inout)::this
call this%AdoptInternalHandle(c_mb_new())
end subroutine
subroutine mb_resize(this,n)
class(vtkMultiBlockDataSet),intent(inout)::this
integer(id),intent(in)::n
if(c_associated(this%GetInternalHandle()).and.n>=0)call c_mb_resize(this%GetInternalHandle(),int(n,c_long_long))
end subroutine
function mb_count(this) result(n)
class(vtkMultiBlockDataSet),intent(in)::this
integer(id)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=int(c_mb_count(this%GetInternalHandle()),id)
end function
subroutine mb_set(this,i,block,ok)
class(vtkMultiBlockDataSet),intent(inout)::this
integer(id),intent(in)::i
class(vtkObjectHandle),intent(in)::block
logical,intent(out)::ok
ok=.false.
if(.not.c_associated(this%GetInternalHandle()))return
if(.not.c_associated(block%GetInternalHandle()))return
ok=c_mb_set(this%GetInternalHandle(),int(i,c_long_long),block%GetInternalHandle())==1
end subroutine
subroutine mb_get(this, i, block)
    class(vtkMultiBlockDataSet), intent(in) :: this
    integer(id), intent(in) :: i
    class(vtkObjectHandle), intent(inout) :: block
    type(c_ptr) :: incoming
    character(32) :: native_type

    native_type = ''
    select type (block)
    type is (vtkObjectHandle)
        native_type = 'vtkDataObject'
    class is (vtkMultiBlockDataSet)
        native_type = 'vtkMultiBlockDataSet'
    class is (vtkImageData)
        native_type = 'vtkImageData'
        block%kind = 1_c_int
    class is (vtkRectilinearGrid)
        native_type = 'vtkRectilinearGrid'
        block%kind = 2_c_int
    class is (vtkStructuredGrid)
        native_type = 'vtkStructuredGrid'
        block%kind = 3_c_int
    class is (vtkPolyData)
        native_type = 'vtkPolyData'
    class is (vtkUnstructuredGrid)
        native_type = 'vtkUnstructuredGrid'
    class is (vtkDataSet)
        native_type = 'vtkDataSet'
    class default
        continue
    end select

    incoming = c_null_ptr
    if (c_associated(this%GetInternalHandle()) .and. len_trim(native_type) > 0) then
        incoming = c_mb_get_typed(this%GetInternalHandle(), int(i,c_long_long), trim(native_type)//c_null_char)
    end if

    call block%AdoptInternalHandle(incoming)
end subroutine
function mb_type(this,i) result(k)
class(vtkMultiBlockDataSet),intent(in)::this
integer(id),intent(in)::i
integer(ip)::k
k=0
if(c_associated(this%GetInternalHandle()))k=int(c_mb_type(this%GetInternalHandle(),int(i,c_long_long)),ip)
end function
subroutine mb_name(this,i,name,ok)
class(vtkMultiBlockDataSet),intent(inout)::this
integer(id),intent(in)::i
character(*),intent(in)::name
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle()))ok=c_mb_name(this%GetInternalHandle(),int(i,c_long_long),trim(name)//c_null_char)==1
end subroutine
subroutine mb_get_name(this,i,name,ok)
class(vtkMultiBlockDataSet),intent(in)::this
integer(id),intent(in)::i
character(*),intent(out)::name
logical,intent(out)::ok
character(c_char)::buf(256)
integer(ip)::j
name='';ok=.false.
if(.not.c_associated(this%GetInternalHandle()))return
ok=c_mb_get_name(this%GetInternalHandle(),int(i,c_long_long),buf,256_c_int)==1
if(.not.ok)return
do j=1,min(len(name),255)
 if(buf(j)==c_null_char)exit
 name(j:j)=buf(j)
enddo
end subroutine
subroutine mb_resize_default(this,n)
class(vtkMultiBlockDataSet),intent(inout)::this
integer(ip),intent(in)::n
call this%mb_resize(int(n,id))
end subroutine
subroutine mb_set_default(this,i,block,ok)
class(vtkMultiBlockDataSet),intent(inout)::this
integer(ip),intent(in)::i
class(vtkObjectHandle),intent(in)::block
logical,intent(out)::ok
call this%mb_set(int(i,id),block,ok)
end subroutine
subroutine mb_get_default(this,i,block)
class(vtkMultiBlockDataSet),intent(in)::this
integer(ip),intent(in)::i
class(vtkObjectHandle),intent(inout)::block
call this%mb_get(int(i,id),block)
end subroutine
function mb_type_default(this,i) result(k)
class(vtkMultiBlockDataSet),intent(in)::this
integer(ip),intent(in)::i
integer(ip)::k
k=this%mb_type(int(i,id))
end function
subroutine mb_name_default(this,i,name,ok)
class(vtkMultiBlockDataSet),intent(inout)::this
integer(ip),intent(in)::i
character(*),intent(in)::name
logical,intent(out)::ok
call this%mb_name(int(i,id),name,ok)
end subroutine
subroutine mb_get_name_default(this,i,name,ok)
class(vtkMultiBlockDataSet),intent(in)::this
integer(ip),intent(in)::i
character(*),intent(out)::name
logical,intent(out)::ok
call this%mb_get_name(int(i,id),name,ok)
end subroutine
end module vtkMultiBlockDataSet_m
