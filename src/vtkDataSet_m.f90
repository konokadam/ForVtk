module vtkDataSet_m
 use iso_c_binding, only: c_associated,c_long_long,c_double,c_null_char,c_int
 use vtkObjectHandle_m, only: vtkObjectHandle
 use vtk_dataset_access_abi_m
 use vtk_generic_array_abi_m, only:c_generic_pointdata,c_generic_celldata
 use vtkPointData_m, only:vtkPointData
 use vtkCellData_m, only:vtkCellData
 implicit none
 private
 public :: vtkDataSet
 type,extends(vtkObjectHandle)::vtkDataSet
 contains
  procedure :: GetNumberOfPoints => ds_np
  procedure :: GetNumberOfCells => ds_nc
  procedure, private :: ds_point
  procedure, private :: ds_point_default
  generic :: GetPoint => ds_point, ds_point_default
  procedure :: GetPointData => ds_pointdata
  procedure :: GetCellData => ds_celldata
  procedure, private :: ds_scalar
  procedure, private :: ds_scalar_default
  generic :: ForVtkGetScalarValue => ds_scalar, ds_scalar_default
 end type
contains
 subroutine ds_pointdata(this,pd)
 class(vtkDataSet),intent(in)::this
 type(vtkPointData),intent(inout)::pd
 call pd%Delete()
 if(c_associated(this%GetInternalHandle()))call pd%AdoptInternalHandle(c_generic_pointdata(this%GetInternalHandle()))
 end subroutine
 subroutine ds_celldata(this,cd)
 class(vtkDataSet),intent(in)::this
 type(vtkCellData),intent(inout)::cd
 call cd%Delete()
 if(c_associated(this%GetInternalHandle()))call cd%AdoptInternalHandle(c_generic_celldata(this%GetInternalHandle()))
 end subroutine
 function ds_np(this) result(n)
  class(vtkDataSet),intent(in)::this
  integer(c_long_long)::n
  n=-1_c_long_long
  if(c_associated(this%GetInternalHandle())) n=c_ds_np(this%GetInternalHandle())
 end function
 function ds_nc(this) result(n)
  class(vtkDataSet),intent(in)::this
  integer(c_long_long)::n
  n=-1_c_long_long
  if(c_associated(this%GetInternalHandle())) n=c_ds_nc(this%GetInternalHandle())
 end function
 subroutine ds_point(this,i,xyz,ok)
  class(vtkDataSet),intent(in)::this
  integer(c_long_long),intent(in)::i
  real(c_double),intent(out)::xyz(3)
  logical,intent(out)::ok
  xyz=0;ok=.false.
  if(c_associated(this%GetInternalHandle())) ok=c_ds_point(this%GetInternalHandle(),i,xyz)==1
 end subroutine
 subroutine ds_scalar(this,association,name,i,value,ok)
  class(vtkDataSet),intent(in)::this
  integer,intent(in)::association
  character(*),intent(in)::name
  integer(c_long_long),intent(in)::i
  real(c_double),intent(out)::value
  logical,intent(out)::ok
  value=0;ok=.false.
  if(c_associated(this%GetInternalHandle())) &
   ok=c_ds_scalar(this%GetInternalHandle(),int(association,c_int),trim(name)//c_null_char,i,value)==1
 end subroutine
 subroutine ds_point_default(this,i,xyz,ok)
  class(vtkDataSet),intent(in)::this
  integer,intent(in)::i
  real(c_double),intent(out)::xyz(3)
  logical,intent(out)::ok
  call this%ds_point(int(i,c_long_long),xyz,ok)
 end subroutine
 subroutine ds_scalar_default(this,association,name,i,value,ok)
  class(vtkDataSet),intent(in)::this
  integer,intent(in)::association,i
  character(*),intent(in)::name
  real(c_double),intent(out)::value
  logical,intent(out)::ok
  call this%ds_scalar(association,name,int(i,c_long_long),value,ok)
 end subroutine
end module
