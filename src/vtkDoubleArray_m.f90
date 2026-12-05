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
use vtk_precision_m, only: rp, ip, id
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
integer(ip),intent(in)::n
if(c_associated(this%GetInternalHandle()).and.n>0)call c_double_components(this%GetInternalHandle(),int(n,c_int))
end subroutine
function arr_getcomponents(this) result(n)
class(vtkDoubleArray),intent(in)::this
integer(ip)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=int(c_double_getcomponents(this%GetInternalHandle()),ip)
end function
function arr_ntuples(this) result(n)
class(vtkDoubleArray),intent(in)::this
integer(id)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=int(c_double_getntuples(this%GetInternalHandle()),id)
end function
function arr_insert(this,x) result(i)
class(vtkDoubleArray),intent(inout)::this
real(rp),intent(in)::x(:)
integer(id)::i
i=-1
if(.not.c_associated(this%GetInternalHandle()))return
if(size(x)/=this%GetNumberOfComponents())return
i=int(c_double_insert(this%GetInternalHandle(),real(x,c_double),int(size(x),c_int)),id)
end function
subroutine arr_get(this,i,x,ok)
class(vtkDoubleArray),intent(in)::this
integer(id),intent(in)::i
real(rp),intent(out)::x(:)
logical,intent(out)::ok
real(c_double) :: native_x(size(x))
ok=.false.
if(.not.c_associated(this%GetInternalHandle()))return
if(size(x)/=this%GetNumberOfComponents())return
ok=c_double_get(this%GetInternalHandle(),int(i,c_long_long),native_x,int(size(x),c_int))==1
if (ok) x = real(native_x, rp)
end subroutine
subroutine arr_set(this,i,x,ok)
class(vtkDoubleArray),intent(inout)::this
integer(id),intent(in)::i
real(rp),intent(in)::x(:)
logical,intent(out)::ok
ok=.false.
if(.not.c_associated(this%GetInternalHandle()))return
if(size(x)/=this%GetNumberOfComponents())return
ok=c_double_set(this%GetInternalHandle(),int(i,c_long_long),real(x,c_double),int(size(x),c_int))==1
end subroutine

subroutine arr_resize(this,n,ok)
class(vtkDoubleArray),intent(inout)::this
integer(id),intent(in)::n
logical,intent(out)::ok
ok=.false.
if (.not.c_associated(this%GetInternalHandle()).or.n<0_id) return
ok=c_c4_resize(this%GetInternalHandle(),int(n,c_long_long))==1
end subroutine
subroutine arr_setvalue(this,i,value,ok)
class(vtkDoubleArray),intent(inout)::this
integer(id),intent(in)::i
real(rp),intent(in)::value
logical,intent(out)::ok
ok=.false.
if (.not.c_associated(this%GetInternalHandle()).or.i<0_id) return
ok=c_c4_setvalue(this%GetInternalHandle(),int(i,c_long_long),real(value,c_double))==1
end subroutine
subroutine arr_getvalue(this,i,value,ok)
class(vtkDoubleArray),intent(in)::this
integer(id),intent(in)::i
real(rp),intent(out)::value
logical,intent(out)::ok
real(c_double) :: native_value
value=0.0_rp
ok=.false.
if (.not.c_associated(this%GetInternalHandle()).or.i<0_id) return
ok=c_c4_getvalue(this%GetInternalHandle(),int(i,c_long_long),native_value)==1
if (ok) value = real(native_value, rp)
end subroutine
end module
