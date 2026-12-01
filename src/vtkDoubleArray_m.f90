module vtkDoubleArray_m
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_double_components
use ForVtkObjectHandleABI_m, only: c_double_get
use ForVtkObjectHandleABI_m, only: c_double_getcomponents
use ForVtkObjectHandleABI_m, only: c_double_getntuples
use ForVtkObjectHandleABI_m, only: c_double_insert
use ForVtkObjectHandleABI_m, only: c_double_name
use ForVtkObjectHandleABI_m, only: c_double_new
use ForVtkObjectHandleABI_m, only: c_double_set
use iso_c_binding, only:c_ptr,c_associated,c_null_char,c_int,c_long_long,c_double
implicit none
private
public :: vtkDoubleArray
type,extends(vtkObjectHandle)::vtkDoubleArray
contains
procedure :: New => arr_new
procedure :: SetName => arr_name
procedure :: SetNumberOfComponents => arr_components
procedure :: GetNumberOfComponents => arr_getcomponents
procedure :: GetNumberOfTuples => arr_ntuples
procedure :: SetNumberOfTuples => arr_resize
procedure :: SetValue => arr_setvalue
procedure :: GetValue => arr_getvalue
procedure :: InsertNextTuple => arr_insert
procedure :: GetTuple => arr_get
procedure :: SetTuple => arr_set
end type
interface
    function c_c4_resize(p,n) bind(c,name="fv_c4_double_resize") result(ok)
        import c_ptr,c_int,c_long_long
        type(c_ptr),value :: p
        integer(c_long_long),value :: n
        integer(c_int) :: ok
    end function
    function c_c4_setvalue(p,i,value) bind(c,name="fv_c4_double_set_value") result(ok)
        import c_ptr,c_int,c_long_long,c_double
        type(c_ptr),value :: p
        integer(c_long_long),value :: i
        real(c_double),value :: value
        integer(c_int) :: ok
    end function
    function c_c4_getvalue(p,i,value) bind(c,name="fv_c4_double_get_value") result(ok)
        import c_ptr,c_int,c_long_long,c_double
        type(c_ptr),value :: p
        integer(c_long_long),value :: i
        real(c_double) :: value
        integer(c_int) :: ok
    end function
end interface
contains
subroutine arr_new(this)
class(vtkDoubleArray),intent(inout)::this
call this%AdoptInternalHandle(c_double_new())
end subroutine
subroutine arr_name(this,name)
class(vtkDoubleArray),intent(inout)::this
character(*),intent(in)::name
if(c_associated(this%GetInternalHandle()))call c_double_name(this%GetInternalHandle(),trim(name)//c_null_char)
end subroutine
subroutine arr_components(this,n)
class(vtkDoubleArray),intent(inout)::this
integer,intent(in)::n
if(c_associated(this%GetInternalHandle()).and.n>0)call c_double_components(this%GetInternalHandle(),int(n,c_int))
end subroutine
function arr_getcomponents(this) result(n)
class(vtkDoubleArray),intent(in)::this
integer::n
n=-1
if(c_associated(this%GetInternalHandle()))n=c_double_getcomponents(this%GetInternalHandle())
end function
function arr_ntuples(this) result(n)
class(vtkDoubleArray),intent(in)::this
integer(c_long_long)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=c_double_getntuples(this%GetInternalHandle())
end function
function arr_insert(this,x) result(i)
class(vtkDoubleArray),intent(inout)::this
real(c_double),intent(in)::x(:)
integer(c_long_long)::i
i=-1
if(.not.c_associated(this%GetInternalHandle()))return
if(size(x)/=this%GetNumberOfComponents())return
i=c_double_insert(this%GetInternalHandle(),x,int(size(x),c_int))
end function
subroutine arr_get(this,i,x,ok)
class(vtkDoubleArray),intent(in)::this
integer(c_long_long),intent(in)::i
real(c_double),intent(out)::x(:)
logical,intent(out)::ok
ok=.false.
if(.not.c_associated(this%GetInternalHandle()))return
if(size(x)/=this%GetNumberOfComponents())return
ok=c_double_get(this%GetInternalHandle(),i,x,int(size(x),c_int))==1
end subroutine
subroutine arr_set(this,i,x,ok)
class(vtkDoubleArray),intent(inout)::this
integer(c_long_long),intent(in)::i
real(c_double),intent(in)::x(:)
logical,intent(out)::ok
ok=.false.
if(.not.c_associated(this%GetInternalHandle()))return
if(size(x)/=this%GetNumberOfComponents())return
ok=c_double_set(this%GetInternalHandle(),i,x,int(size(x),c_int))==1
end subroutine

subroutine arr_resize(this,n,ok)
class(vtkDoubleArray),intent(inout)::this
integer(c_long_long),intent(in)::n
logical,intent(out)::ok
ok=.false.
if (.not.c_associated(this%GetInternalHandle()).or.n<0_c_long_long) return
ok=c_c4_resize(this%GetInternalHandle(),n)==1
end subroutine
subroutine arr_setvalue(this,i,value,ok)
class(vtkDoubleArray),intent(inout)::this
integer(c_long_long),intent(in)::i
real(c_double),intent(in)::value
logical,intent(out)::ok
ok=.false.
if (.not.c_associated(this%GetInternalHandle()).or.i<0_c_long_long) return
ok=c_c4_setvalue(this%GetInternalHandle(),i,value)==1
end subroutine
subroutine arr_getvalue(this,i,value,ok)
class(vtkDoubleArray),intent(in)::this
integer(c_long_long),intent(in)::i
real(c_double),intent(out)::value
logical,intent(out)::ok
value=0.0_c_double
ok=.false.
if (.not.c_associated(this%GetInternalHandle()).or.i<0_c_long_long) return
ok=c_c4_getvalue(this%GetInternalHandle(),i,value)==1
end subroutine
end module
