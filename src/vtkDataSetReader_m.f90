module vtkDataSetReader_m
use iso_c_binding, only:c_associated,c_null_char,c_int
use vtkObjectHandle_m
use vtkUnstructuredGrid_m, only:vtkUnstructuredGrid
use vtkPolyData_m, only:vtkPolyData
use vtkStructuredGrid_m, only:vtkStructuredGrid
use vtk_legacy_abi_m
implicit none
private
public :: vtkDataSetReader
type,extends(vtkObjectHandle)::vtkDataSetReader
contains
procedure :: New => reader_new
procedure :: SetFileName => reader_file
procedure :: Update => reader_update
procedure :: GetDataSetType => reader_type
procedure,private :: output_ug,output_pd,output_sg
generic :: GetOutput => output_ug,output_pd,output_sg
end type
contains
subroutine reader_new(this)
class(vtkDataSetReader),intent(inout)::this
call this%AdoptInternalHandle(hb_reader_new())
end subroutine
subroutine reader_file(this,s)
class(vtkDataSetReader),intent(inout)::this
character(*),intent(in)::s
if(c_associated(this%GetInternalHandle()))call hb_reader_file(this%GetInternalHandle(),trim(s)//c_null_char)
end subroutine
subroutine reader_update(this,ok)
class(vtkDataSetReader),intent(inout)::this
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle()))ok=hb_reader_update(this%GetInternalHandle())==1
end subroutine
function reader_type(this) result(k)
class(vtkDataSetReader),intent(in)::this
integer::k
k=0
if(c_associated(this%GetInternalHandle()))k=hb_reader_type(this%GetInternalHandle())
end function
subroutine output_ug(this,g)
class(vtkDataSetReader),intent(in)::this
type(vtkUnstructuredGrid),intent(inout)::g
call g%Delete()
if(c_associated(this%GetInternalHandle()))call g%AdoptInternalHandle(hb_reader_output(this%GetInternalHandle(),1_c_int))
end subroutine
subroutine output_pd(this,g)
class(vtkDataSetReader),intent(in)::this
type(vtkPolyData),intent(inout)::g
call g%Delete()
if(c_associated(this%GetInternalHandle()))call g%AdoptInternalHandle(hb_reader_output(this%GetInternalHandle(),2_c_int))
end subroutine
subroutine output_sg(this,g)
class(vtkDataSetReader),intent(in)::this
type(vtkStructuredGrid),intent(inout)::g
call g%Delete()
g%kind=3_c_int
if(c_associated(this%GetInternalHandle()))call g%AdoptInternalHandle(hb_reader_output(this%GetInternalHandle(),3_c_int))
end subroutine
end module
