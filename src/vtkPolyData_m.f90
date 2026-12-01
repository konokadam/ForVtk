module vtkPolyData_m
use vtkObjectHandle_m, only: vtkObjectHandle
use ForVtkObjectHandleABI_m, only: c_poly_insert_cell
use ForVtkObjectHandleABI_m, only: c_poly_addcell
use ForVtkObjectHandleABI_m, only: c_poly_cell_ids
use ForVtkObjectHandleABI_m, only: c_poly_cell_size
use ForVtkObjectHandleABI_m, only: c_poly_cell_type
use ForVtkObjectHandleABI_m, only: c_poly_celldata
use ForVtkObjectHandleABI_m, only: c_poly_getpoints
use ForVtkObjectHandleABI_m, only: c_poly_nc
use ForVtkObjectHandleABI_m, only: c_poly_new
use ForVtkObjectHandleABI_m, only: c_poly_np
use ForVtkObjectHandleABI_m, only: c_poly_pointdata
use ForVtkObjectHandleABI_m, only: c_poly_setcelldata
use ForVtkObjectHandleABI_m, only: c_poly_setpointdata
use ForVtkObjectHandleABI_m, only: c_poly_setpoints
use vtkPoints_m, only: vtkPoints
use vtkPointData_m, only: vtkPointData
use vtkCellData_m, only: vtkCellData
use iso_c_binding, only: c_associated,c_int,c_long_long
implicit none
private
public :: vtkPolyData
type, extends(vtkObjectHandle) :: vtkPolyData
contains
procedure :: New => poly_new
procedure :: InsertNextCell => poly_insert_cell
procedure :: SetPoints => poly_setpoints
procedure :: GetPoints => poly_getpoints
procedure :: GetNumberOfPoints => poly_np
procedure :: GetNumberOfCells => poly_nc
! ForVtk-specific convenience helper (not a native VTK method).
procedure :: ForVtkInsertNextVertex => poly_vertex
! ForVtk-specific convenience helper (not a native VTK method).
procedure :: ForVtkInsertNextLine => poly_line
! ForVtk-specific convenience helper (not a native VTK method).
procedure :: ForVtkInsertNextTriangle => poly_triangle
procedure :: GetPointData => poly_getpd
procedure :: GetCellData => poly_getcd
! ForVtk helper: deep-copy data into the dataset; not a native VTK method.
procedure :: ForVtkCopyPointData => poly_setpd
! Legacy compatibility alias (deprecated).
! ForVtk helper: deep-copy data into the dataset; not a native VTK method.
procedure :: ForVtkCopyCellData => poly_setcd
! Legacy compatibility alias (deprecated).
procedure :: GetCellType => poly_get_cell_type
procedure :: GetCellPointIds => poly_get_cell_ids
end type
contains
subroutine poly_new(this)
class(vtkPolyData),intent(inout)::this
call this%AdoptInternalHandle(c_poly_new())
end subroutine
subroutine poly_setpoints(this,p)
class(vtkPolyData),intent(inout)::this
type(vtkPoints),intent(in)::p
if(c_associated(this%GetInternalHandle()).and.c_associated(p%GetInternalHandle())) &
 call c_poly_setpoints(this%GetInternalHandle(),p%GetInternalHandle())
end subroutine
subroutine poly_getpoints(this,p)
class(vtkPolyData),intent(in)::this
type(vtkPoints),intent(inout)::p
call p%Delete()
if(c_associated(this%GetInternalHandle()))call p%AdoptInternalHandle(c_poly_getpoints(this%GetInternalHandle()))
end subroutine
function poly_np(this) result(n)
class(vtkPolyData),intent(in)::this
integer(c_long_long)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=c_poly_np(this%GetInternalHandle())
end function
function poly_nc(this) result(n)
class(vtkPolyData),intent(in)::this
integer(c_long_long)::n
n=-1
if(c_associated(this%GetInternalHandle()))n=c_poly_nc(this%GetInternalHandle())
end function
! Fortran array adaptation of vtkPolyData::InsertNextCell.
! Point IDs and returned global cell IDs are zero-based; -1 means rejected.
function poly_insert_cell(this, cellType, pointIds) result(n)
    class(vtkPolyData), intent(inout) :: this
    integer, intent(in) :: cellType
    integer(c_long_long), intent(in) :: pointIds(:)
    integer(c_long_long) :: n

    n = -1_c_long_long
    if (.not. c_associated(this%GetInternalHandle())) return
    if (size(pointIds, kind=c_long_long) == 0) return

    n = c_poly_insert_cell(this%GetInternalHandle(), int(cellType, c_int), &
        size(pointIds, kind=c_long_long), pointIds)
end function poly_insert_cell

function poly_vertex(this,a) result(i)
class(vtkPolyData),intent(inout)::this
integer(c_long_long),intent(in)::a
integer(c_long_long)::i
i=-1
if(c_associated(this%GetInternalHandle()))i=c_poly_addcell(this%GetInternalHandle(),1_c_int,[a],1_c_int)
end function
function poly_line(this,a,b) result(i)
class(vtkPolyData),intent(inout)::this
integer(c_long_long),intent(in)::a,b
integer(c_long_long)::i
i=-1
if(c_associated(this%GetInternalHandle()))i=c_poly_addcell(this%GetInternalHandle(),2_c_int,[a,b],2_c_int)
end function
function poly_triangle(this,a,b,c) result(i)
class(vtkPolyData),intent(inout)::this
integer(c_long_long),intent(in)::a,b,c
integer(c_long_long)::i
i=-1
if(c_associated(this%GetInternalHandle()))i=c_poly_addcell(this%GetInternalHandle(),3_c_int,[a,b,c],3_c_int)
end function
subroutine poly_getpd(this,d)
class(vtkPolyData),intent(in)::this
type(vtkPointData),intent(inout)::d
call d%Delete()
if(c_associated(this%GetInternalHandle()))call d%AdoptInternalHandle(c_poly_pointdata(this%GetInternalHandle()))
end subroutine
subroutine poly_getcd(this,d)
class(vtkPolyData),intent(in)::this
type(vtkCellData),intent(inout)::d
call d%Delete()
if(c_associated(this%GetInternalHandle()))call d%AdoptInternalHandle(c_poly_celldata(this%GetInternalHandle()))
end subroutine
subroutine poly_setpd(this,d)
class(vtkPolyData),intent(inout)::this
type(vtkPointData),intent(in)::d
if(c_associated(this%GetInternalHandle()).and.c_associated(d%GetInternalHandle())) &
 call c_poly_setpointdata(this%GetInternalHandle(),d%GetInternalHandle())
end subroutine
subroutine poly_setcd(this,d)
class(vtkPolyData),intent(inout)::this
type(vtkCellData),intent(in)::d
if(c_associated(this%GetInternalHandle()).and.c_associated(d%GetInternalHandle())) &
 call c_poly_setcelldata(this%GetInternalHandle(),d%GetInternalHandle())
end subroutine

! ForVtk Stage14K20P: native VTK cell type and helper to retrieve 0-based point IDs.
function poly_get_cell_type(this,cellId) result(cellType)
class(vtkPolyData),intent(in)::this
integer(c_long_long),intent(in)::cellId
integer(c_int)::cellType
cellType=-1_c_int
if (.not.c_associated(this%GetInternalHandle())) return
cellType=c_poly_cell_type(this%GetInternalHandle(),cellId)
end function
subroutine poly_get_cell_ids(this,cellId,pointIds,status)
class(vtkPolyData),intent(in)::this
integer(c_long_long),intent(in)::cellId
integer(c_long_long),allocatable,intent(out)::pointIds(:)
integer(c_int),intent(out),optional::status
integer(c_long_long)::n,got
allocate(pointIds(0))
if(present(status))status=-1_c_int
if (.not.c_associated(this%GetInternalHandle())) return
n=c_poly_cell_size(this%GetInternalHandle(),cellId)
if(n<0_c_long_long)return
if(n==0_c_long_long)then
 if(present(status))status=0_c_int
 return
end if
deallocate(pointIds)
allocate(pointIds(n))
got=c_poly_cell_ids(this%GetInternalHandle(),cellId,pointIds,n)
if(got/=n)then
 deallocate(pointIds)
 allocate(pointIds(0))
 return
end if
if(present(status))status=0_c_int
end subroutine
end module
