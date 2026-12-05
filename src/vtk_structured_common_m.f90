module vtk_structured_common_m
use vtk_precision_m, only: rp, ip, id
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_struct_celldata
use ForVtkObjectHandleABI_m, only: c_struct_dimensions
use ForVtkObjectHandleABI_m, only: c_struct_get_dimensions
use ForVtkObjectHandleABI_m, only: c_struct_getpoints
use ForVtkObjectHandleABI_m, only: c_struct_nc
use ForVtkObjectHandleABI_m, only: c_struct_np
use ForVtkObjectHandleABI_m, only: c_struct_origin
use ForVtkObjectHandleABI_m, only: c_struct_pointdata
use ForVtkObjectHandleABI_m, only: c_struct_reader_file
use ForVtkObjectHandleABI_m, only: c_struct_reader_output
use ForVtkObjectHandleABI_m, only: c_struct_reader_update
use ForVtkObjectHandleABI_m, only: c_struct_setcelldata
use ForVtkObjectHandleABI_m, only: c_struct_setcoords
use ForVtkObjectHandleABI_m, only: c_struct_setpointdata
use ForVtkObjectHandleABI_m, only: c_struct_setpoints
use ForVtkObjectHandleABI_m, only: c_struct_spacing
use ForVtkObjectHandleABI_m, only: c_struct_writer_file
use ForVtkObjectHandleABI_m, only: c_struct_writer_input
use ForVtkObjectHandleABI_m, only: c_struct_writer_write
use vtkPoints_m,only:vtkPoints
use vtkDoubleArray_m,only:vtkDoubleArray
use vtkDataArray_m,only:vtkDataArray
use vtkPointData_m,only:vtkPointData
use vtkCellData_m,only:vtkCellData
use iso_c_binding,only:c_associated,c_int,c_long_long,c_double,c_null_char,c_ptr,c_null_ptr
implicit none
private
public :: vtkStructuredBase,vtkStructuredReaderBase,vtkStructuredWriterBase
type,extends(vtkObjectHandle) :: vtkStructuredBase
integer(c_int) :: kind=0
contains
procedure, public :: CopyAssignmentMetadataFrom => structured_copy_assignment_metadata
procedure :: SetDimensions => set_dims
procedure :: GetDimensions => get_dims
procedure :: SetOrigin => set_origin
procedure :: SetSpacing => set_spacing
procedure :: SetPoints => set_points
procedure :: GetPoints => get_points
procedure :: GetNumberOfPoints => np
procedure :: GetNumberOfCells => nc
procedure :: GetPointData => get_pd
procedure :: GetCellData => get_cd
! ForVtk helper: deep-copy data into the dataset; not a native VTK method.
procedure :: ForVtkCopyPointData => set_pd
! Legacy compatibility alias (deprecated).
! ForVtk helper: deep-copy data into the dataset; not a native VTK method.
procedure :: ForVtkCopyCellData => set_cd
! Legacy compatibility alias (deprecated).
procedure, private :: set_x
procedure, private :: set_x_generic
generic :: SetXCoordinates => set_x, set_x_generic
procedure, private :: set_y
procedure, private :: set_y_generic
generic :: SetYCoordinates => set_y, set_y_generic
procedure, private :: set_z
procedure, private :: set_z_generic
generic :: SetZCoordinates => set_z, set_z_generic
procedure, private :: get_x
procedure, private :: get_x_generic
generic :: GetXCoordinates => get_x, get_x_generic
procedure, private :: get_y
procedure, private :: get_y_generic
generic :: GetYCoordinates => get_y, get_y_generic
procedure, private :: get_z
procedure, private :: get_z_generic
generic :: GetZCoordinates => get_z, get_z_generic
end type
type,extends(vtkObjectHandle) :: vtkStructuredReaderBase
integer(c_int)::kind=0
contains
procedure :: SetFileName => reader_file
procedure :: Update => reader_update
procedure :: GetOutputHandle => reader_output
end type
type,extends(vtkObjectHandle) :: vtkStructuredWriterBase
integer(c_int)::kind=0
contains
procedure :: SetFileName => writer_file
procedure :: SetInputHandle => writer_input
procedure :: Write => writer_write
end type
interface
    subroutine c_coords_set(p, axis, a) bind(C, name="fv_struct_setcoords_generic")
        import :: c_ptr, c_int
        type(c_ptr), value :: p, a
        integer(c_int), value :: axis
    end subroutine
    function c_coords_get(p, axis, exact_double) result(a) bind(C, name="fv_struct_getcoords_generic")
        import :: c_ptr, c_int
        type(c_ptr), value :: p
        integer(c_int), value :: axis, exact_double
        type(c_ptr) :: a
    end function
end interface
contains
! Preserve the structured dataset discriminator when copying a wrapper.
subroutine structured_copy_assignment_metadata(this, source)
    class(vtkStructuredBase), intent(inout) :: this
    class(vtkObjectHandle), intent(in) :: source

    select type (source)
    class is (vtkStructuredBase)
        this%kind = source%kind
    class default
        error stop 'ForVtk: structured assignment metadata type mismatch'
    end select
end subroutine structured_copy_assignment_metadata

subroutine set_dims(this,d)
class(vtkStructuredBase),intent(inout)::this
integer(ip), intent(in) :: d(3)
if(c_associated(this%GetInternalHandle()))call c_struct_dimensions(this%GetInternalHandle(),this%kind,int(d,c_int))
end subroutine
! Original VTK GetDimensions method; not a ForVtk helper.
subroutine get_dims(this,d)
class(vtkStructuredBase),intent(in)::this
integer(ip), intent(out) :: d(3)
integer(c_int) :: status, native_d(3)
d = 0_ip
if(.not.c_associated(this%GetInternalHandle()))return
status=c_struct_get_dimensions(this%GetInternalHandle(),this%kind,native_d)
if (status == 1_c_int) d = int(native_d, ip)
end subroutine
subroutine set_origin(this,x)
class(vtkStructuredBase),intent(inout)::this
real(rp), intent(in) :: x(3)
if (c_associated(this%GetInternalHandle())) &
    call c_struct_origin(this%GetInternalHandle(), this%kind, real(x, c_double))
end subroutine
subroutine set_spacing(this,x)
class(vtkStructuredBase),intent(inout)::this
real(rp), intent(in) :: x(3)
if (c_associated(this%GetInternalHandle())) &
    call c_struct_spacing(this%GetInternalHandle(), this%kind, real(x, c_double))
end subroutine
subroutine set_points(this,p)
class(vtkStructuredBase),intent(inout)::this
type(vtkPoints),intent(in)::p
if(c_associated(this%GetInternalHandle()).and.c_associated(p%GetInternalHandle())) &
 call c_struct_setpoints(this%GetInternalHandle(),this%kind,p%GetInternalHandle())
end subroutine
subroutine get_points(this,p)
class(vtkStructuredBase),intent(in)::this
type(vtkPoints),intent(inout)::p
call p%Delete()
if(c_associated(this%GetInternalHandle()))call p%AdoptInternalHandle(c_struct_getpoints(this%GetInternalHandle(),this%kind))
end subroutine
function np(this) result(n)
class(vtkStructuredBase),intent(in)::this
integer(id) :: n
n = -1_id
if(c_associated(this%GetInternalHandle()))n=int(c_struct_np(this%GetInternalHandle(),this%kind),id)
end function
function nc(this) result(n)
class(vtkStructuredBase),intent(in)::this
integer(id) :: n
n = -1_id
if(c_associated(this%GetInternalHandle()))n=int(c_struct_nc(this%GetInternalHandle(),this%kind),id)
end function
subroutine get_pd(this,d)
class(vtkStructuredBase),intent(in)::this
type(vtkPointData),intent(inout)::d
call d%Delete()
if(c_associated(this%GetInternalHandle()))call d%AdoptInternalHandle(c_struct_pointdata(this%GetInternalHandle(),this%kind))
end subroutine
subroutine get_cd(this,d)
class(vtkStructuredBase),intent(in)::this
type(vtkCellData),intent(inout)::d
call d%Delete()
if(c_associated(this%GetInternalHandle()))call d%AdoptInternalHandle(c_struct_celldata(this%GetInternalHandle(),this%kind))
end subroutine
subroutine set_pd(this,d)
class(vtkStructuredBase),intent(inout)::this
type(vtkPointData),intent(in)::d
if(c_associated(this%GetInternalHandle()).and.c_associated(d%GetInternalHandle())) &
 call c_struct_setpointdata(this%GetInternalHandle(),this%kind,d%GetInternalHandle())
end subroutine
subroutine set_cd(this,d)
class(vtkStructuredBase),intent(inout)::this
type(vtkCellData),intent(in)::d
if(c_associated(this%GetInternalHandle()).and.c_associated(d%GetInternalHandle())) &
 call c_struct_setcelldata(this%GetInternalHandle(),this%kind,d%GetInternalHandle())
end subroutine
subroutine set_coord(this,axis,a)
class(vtkStructuredBase),intent(inout)::this
integer(c_int),intent(in)::axis
type(vtkDoubleArray),intent(in)::a
if(this%kind/=2)return
if(c_associated(this%GetInternalHandle()).and.c_associated(a%GetInternalHandle())) &
 call c_struct_setcoords(this%GetInternalHandle(),axis,a%GetInternalHandle())
end subroutine
subroutine get_coord(this,axis,a)
class(vtkStructuredBase),intent(in)::this
integer(c_int),intent(in)::axis
type(vtkDoubleArray),intent(inout)::a
call a%Delete()
if(this%kind/=2)return
if(c_associated(this%GetInternalHandle()))call a%AdoptInternalHandle(c_coords_get(this%GetInternalHandle(),axis,1_c_int))
end subroutine
subroutine set_x(this,a)
class(vtkStructuredBase),intent(inout)::this
type(vtkDoubleArray),intent(in)::a
call set_coord(this,0_c_int,a)
end subroutine
subroutine set_y(this,a)
class(vtkStructuredBase),intent(inout)::this
type(vtkDoubleArray),intent(in)::a
call set_coord(this,1_c_int,a)
end subroutine
subroutine set_z(this,a)
class(vtkStructuredBase),intent(inout)::this
type(vtkDoubleArray),intent(in)::a
call set_coord(this,2_c_int,a)
end subroutine
subroutine get_x(this,a)
class(vtkStructuredBase),intent(in)::this
type(vtkDoubleArray),intent(inout)::a
call get_coord(this,0_c_int,a)
end subroutine
subroutine get_y(this,a)
class(vtkStructuredBase),intent(in)::this
type(vtkDoubleArray),intent(inout)::a
call get_coord(this,1_c_int,a)
end subroutine
subroutine get_z(this,a)
class(vtkStructuredBase),intent(in)::this
type(vtkDoubleArray),intent(inout)::a
call get_coord(this,2_c_int,a)
end subroutine
subroutine set_x_generic(this, a)
    class(vtkStructuredBase), intent(inout) :: this
    type(vtkDataArray), intent(in) :: a

    if (this%kind /= 2) return
    if (.not. c_associated(this%GetInternalHandle())) return
    if (.not. c_associated(a%GetInternalHandle())) return
    call c_coords_set(this%GetInternalHandle(), 0_c_int, a%GetInternalHandle())
end subroutine

subroutine get_x_generic(this, a)
    class(vtkStructuredBase), intent(in) :: this
    type(vtkDataArray), intent(inout) :: a

    call a%Delete()
    if (this%kind /= 2) return
    if (.not. c_associated(this%GetInternalHandle())) return
    call a%AdoptInternalHandle(c_coords_get(this%GetInternalHandle(), 0_c_int, 0_c_int))
end subroutine

subroutine set_y_generic(this, a)
    class(vtkStructuredBase), intent(inout) :: this
    type(vtkDataArray), intent(in) :: a

    if (this%kind /= 2) return
    if (.not. c_associated(this%GetInternalHandle())) return
    if (.not. c_associated(a%GetInternalHandle())) return
    call c_coords_set(this%GetInternalHandle(), 1_c_int, a%GetInternalHandle())
end subroutine

subroutine get_y_generic(this, a)
    class(vtkStructuredBase), intent(in) :: this
    type(vtkDataArray), intent(inout) :: a

    call a%Delete()
    if (this%kind /= 2) return
    if (.not. c_associated(this%GetInternalHandle())) return
    call a%AdoptInternalHandle(c_coords_get(this%GetInternalHandle(), 1_c_int, 0_c_int))
end subroutine

subroutine set_z_generic(this, a)
    class(vtkStructuredBase), intent(inout) :: this
    type(vtkDataArray), intent(in) :: a

    if (this%kind /= 2) return
    if (.not. c_associated(this%GetInternalHandle())) return
    if (.not. c_associated(a%GetInternalHandle())) return
    call c_coords_set(this%GetInternalHandle(), 2_c_int, a%GetInternalHandle())
end subroutine

subroutine get_z_generic(this, a)
    class(vtkStructuredBase), intent(in) :: this
    type(vtkDataArray), intent(inout) :: a

    call a%Delete()
    if (this%kind /= 2) return
    if (.not. c_associated(this%GetInternalHandle())) return
    call a%AdoptInternalHandle(c_coords_get(this%GetInternalHandle(), 2_c_int, 0_c_int))
end subroutine

subroutine reader_file(this,name)
class(vtkStructuredReaderBase),intent(inout)::this
character(*),intent(in)::name
if(c_associated(this%GetInternalHandle()))call c_struct_reader_file(this%GetInternalHandle(),this%kind,trim(name)//c_null_char)
end subroutine
subroutine reader_update(this,ok)
class(vtkStructuredReaderBase),intent(inout)::this
logical,intent(out)::ok
ok=.false.
if(c_associated(this%GetInternalHandle()))ok=c_struct_reader_update(this%GetInternalHandle(),this%kind)==1
end subroutine
function reader_output(this) result(p)
class(vtkStructuredReaderBase),intent(in)::this
type(c_ptr)::p
p=c_null_ptr
if(c_associated(this%GetInternalHandle()))p=c_struct_reader_output(this%GetInternalHandle(),this%kind)
end function
subroutine writer_file(this,name)
class(vtkStructuredWriterBase),intent(inout)::this
character(*),intent(in)::name
if(c_associated(this%GetInternalHandle()))call c_struct_writer_file(this%GetInternalHandle(),this%kind,trim(name)//c_null_char)
end subroutine
subroutine writer_input(this,p)
class(vtkStructuredWriterBase),intent(inout)::this
type(c_ptr),intent(in)::p
if(c_associated(this%GetInternalHandle()).and.c_associated(p))call c_struct_writer_input(this%GetInternalHandle(),this%kind,p)
end subroutine
function writer_write(this) result(ok)
class(vtkStructuredWriterBase),intent(inout)::this
integer::ok
ok=0
if(c_associated(this%GetInternalHandle()))ok=c_struct_writer_write(this%GetInternalHandle(),this%kind)
end function
end module
