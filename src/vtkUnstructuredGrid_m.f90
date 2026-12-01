module vtkUnstructuredGrid_m
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_grid_cell_ids
use ForVtkObjectHandleABI_m, only: c_grid_cell_size
use ForVtkObjectHandleABI_m, only: c_grid_cell_type
use ForVtkObjectHandleABI_m, only: c_grid_celldata
use ForVtkObjectHandleABI_m, only: c_grid_getpoints
use ForVtkObjectHandleABI_m, only: c_grid_insert_cell
use ForVtkObjectHandleABI_m, only: c_grid_nc
use ForVtkObjectHandleABI_m, only: c_grid_new
use ForVtkObjectHandleABI_m, only: c_grid_np
use ForVtkObjectHandleABI_m, only: c_grid_pointdata
use ForVtkObjectHandleABI_m, only: c_grid_setcelldata
use ForVtkObjectHandleABI_m, only: c_grid_setpointdata
use ForVtkObjectHandleABI_m, only: c_grid_setpoints
use ForVtkObjectHandleABI_m, only: c_grid_triangle
use vtkPoints_m,only:vtkPoints
use vtkPointData_m,only:vtkPointData
use vtkCellData_m,only:vtkCellData
use, intrinsic :: iso_c_binding, only: c_int
use iso_c_binding,only:c_associated,c_long_long
implicit none
private
public :: vtkUnstructuredGrid
type,extends(vtkObjectHandle)::vtkUnstructuredGrid
contains
procedure :: New => grid_new
procedure :: SetPoints => grid_set
procedure :: GetPoints => grid_get
procedure :: GetNumberOfPoints => grid_np
procedure :: GetNumberOfCells => grid_nc
procedure :: InsertNextCell => grid_insert_cell
! ForVtk-specific convenience helper (not a native VTK method).
procedure :: ForVtkInsertNextTriangle => grid_tri
procedure :: GetPointData => grid_getpd
procedure :: GetCellData => grid_getcd
! ForVtk helper: deep-copy data into the dataset; not a native VTK method.
procedure :: ForVtkCopyPointData => grid_setpd
! Legacy compatibility alias (deprecated).
! ForVtk helper: deep-copy data into the dataset; not a native VTK method.
procedure :: ForVtkCopyCellData => grid_setcd
! Legacy compatibility alias (deprecated).
procedure :: GetCellType => grid_get_cell_type
procedure :: GetCellPointIds => grid_get_cell_ids
end type
contains
subroutine grid_new(this)
class(vtkUnstructuredGrid),intent(inout)::this
call this%AdoptInternalHandle(c_grid_new())
end subroutine
subroutine grid_set(this,pts)
class(vtkUnstructuredGrid),intent(inout)::this
type(vtkPoints),intent(in)::pts
if(c_associated(this%GetInternalHandle()).and. &
        & c_associated(pts%GetInternalHandle()))call c_grid_setpoints(this%GetInternalHandle(),pts%GetInternalHandle())
end subroutine
subroutine grid_get(this,pts)
class(vtkUnstructuredGrid),intent(in)::this
type(vtkPoints),intent(inout)::pts
call pts%Delete()
if(c_associated(this%GetInternalHandle()))call pts%AdoptInternalHandle(c_grid_getpoints(this%GetInternalHandle()))
end subroutine
function grid_np(this) result(n)
class(vtkUnstructuredGrid),intent(in)::this
integer(c_long_long)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=c_grid_np(this%GetInternalHandle())
end function
function grid_nc(this) result(n)
class(vtkUnstructuredGrid),intent(in)::this
integer(c_long_long)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=c_grid_nc(this%GetInternalHandle())
end function
function grid_tri(this,a,b,c) result(n)
class(vtkUnstructuredGrid),intent(inout)::this
integer(c_long_long),intent(in)::a,b,c
integer(c_long_long)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=c_grid_triangle(this%GetInternalHandle(),a,b,c)
end function
function grid_insert_cell(this,cellType,pointIds) result(n)
    class(vtkUnstructuredGrid), intent(inout) :: this
    integer, intent(in) :: cellType
    integer(c_long_long), intent(in) :: pointIds(:)
    integer(c_long_long) :: n

    n = -1_c_long_long
    if (.not. c_associated(this%GetInternalHandle())) return
    if (size(pointIds) == 0) return
    n = c_grid_insert_cell(this%GetInternalHandle(), int(cellType, c_int), &
        int(size(pointIds), c_long_long), pointIds)
end function grid_insert_cell

subroutine grid_getpd(this,d)
class(vtkUnstructuredGrid),intent(in)::this
type(vtkPointData),intent(inout)::d
call d%Delete()
if(c_associated(this%GetInternalHandle()))call d%AdoptInternalHandle(c_grid_pointdata(this%GetInternalHandle()))
end subroutine
subroutine grid_getcd(this,d)
class(vtkUnstructuredGrid),intent(in)::this
type(vtkCellData),intent(inout)::d
call d%Delete()
if(c_associated(this%GetInternalHandle()))call d%AdoptInternalHandle(c_grid_celldata(this%GetInternalHandle()))
end subroutine
subroutine grid_setpd(this,d)
class(vtkUnstructuredGrid),intent(inout)::this
type(vtkPointData),intent(in)::d
if(c_associated(this%GetInternalHandle()).and.c_associated(d%GetInternalHandle())) &
 call c_grid_setpointdata(this%GetInternalHandle(),d%GetInternalHandle())
end subroutine
subroutine grid_setcd(this,d)
class(vtkUnstructuredGrid),intent(inout)::this
type(vtkCellData),intent(in)::d
if(c_associated(this%GetInternalHandle()).and.c_associated(d%GetInternalHandle())) &
 call c_grid_setcelldata(this%GetInternalHandle(),d%GetInternalHandle())
end subroutine

! ForVtk Stage14K20P: native VTK cell type and helper to retrieve 0-based point IDs.
function grid_get_cell_type(this,cellId) result(cellType)
class(vtkUnstructuredGrid),intent(in)::this
integer(c_long_long),intent(in)::cellId
integer(c_int)::cellType
cellType=-1_c_int
if (.not.c_associated(this%GetInternalHandle())) return
cellType=c_grid_cell_type(this%GetInternalHandle(),cellId)
end function
subroutine grid_get_cell_ids(this,cellId,pointIds,status)
class(vtkUnstructuredGrid),intent(in)::this
integer(c_long_long),intent(in)::cellId
integer(c_long_long),allocatable,intent(out)::pointIds(:)
integer(c_int),intent(out),optional::status
integer(c_long_long)::n,got
allocate(pointIds(0))
if(present(status))status=-1_c_int
if (.not.c_associated(this%GetInternalHandle())) return
n=c_grid_cell_size(this%GetInternalHandle(),cellId)
if(n<0_c_long_long)return
if(n==0_c_long_long)then
 if(present(status))status=0_c_int
 return
end if
deallocate(pointIds)
allocate(pointIds(n))
got=c_grid_cell_ids(this%GetInternalHandle(),cellId,pointIds,n)
if(got/=n)then
 deallocate(pointIds)
 allocate(pointIds(0))
 return
end if
if(present(status))status=0_c_int
end subroutine
end module
