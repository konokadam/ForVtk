module vtkEnSightGoldReader_m
use iso_c_binding, only: c_associated,c_null_char,c_int
use vtkObjectHandle_m, only: vtkObjectHandle
use vtkMultiBlockDataSet_m, only: vtkMultiBlockDataSet
use vtk_ensight_abi_m
implicit none
private
public :: vtkEnSightGoldReader
type,extends(vtkObjectHandle)::vtkEnSightGoldReader
contains
 procedure :: New => ens_new
 procedure :: SetCaseFileName => ens_case
 procedure :: Update => ens_update
 procedure :: GetOutput => ens_output
 procedure :: for_GetGeometryCounts => ens_geometry
end type
contains
subroutine ens_new(this)
 class(vtkEnSightGoldReader),intent(inout)::this
 call this%Delete()
 call this%AdoptInternalHandle(es_new())
end subroutine
subroutine ens_case(this,name)
 class(vtkEnSightGoldReader),intent(inout)::this
 character(*),intent(in)::name
 if(c_associated(this%GetInternalHandle())) call es_case(this%GetInternalHandle(),trim(name)//c_null_char)
end subroutine
subroutine ens_update(this,ok)
 class(vtkEnSightGoldReader),intent(inout)::this
 logical,intent(out)::ok
 ok=.false.
 if(c_associated(this%GetInternalHandle())) ok=es_update(this%GetInternalHandle())==1
end subroutine
subroutine ens_output(this,mb)
 class(vtkEnSightGoldReader),intent(in)::this
 type(vtkMultiBlockDataSet),intent(inout)::mb
 call mb%Delete()
 if(c_associated(this%GetInternalHandle())) call mb%AdoptInternalHandle(es_output(this%GetInternalHandle()))
end subroutine
subroutine ens_geometry(this,np,nc)
 class(vtkEnSightGoldReader),intent(in)::this
 integer,intent(out)::np,nc
 integer(c_int)::a,b
 a=0;b=0
 if(c_associated(this%GetInternalHandle())) call es_geometry(this%GetInternalHandle(),a,b)
 np=int(a);nc=int(b)
end subroutine
end module
