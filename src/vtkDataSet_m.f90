module vtkDataSet_m
 use iso_c_binding, only: c_associated,c_long_long,c_double,c_null_char,c_int
 use vtk_precision_m, only: rp, ip, id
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
  integer(id)::n
  n=-1_id
  if(c_associated(this%GetInternalHandle())) n=c_ds_np(this%GetInternalHandle())
 end function
 function ds_nc(this) result(n)
  class(vtkDataSet),intent(in)::this
  integer(id)::n
  n=-1_id
  if(c_associated(this%GetInternalHandle())) n=c_ds_nc(this%GetInternalHandle())
 end function
 subroutine ds_point(this,i,xyz,ok)
  class(vtkDataSet),intent(in)::this
  integer(id),intent(in)::i
  real(rp),intent(out)::xyz(3)
  logical,intent(out)::ok
  real(c_double) :: native_xyz(3)

  xyz = 0.0_rp
  ok = .false.
  if (c_associated(this%GetInternalHandle())) then
   ok = c_ds_point(this%GetInternalHandle(), int(i,c_long_long), native_xyz) == 1
   if (ok) xyz = real(native_xyz, rp)
  end if
 end subroutine
 subroutine ds_scalar(this,association,name,i,value,ok)
  class(vtkDataSet),intent(in)::this
  integer(ip),intent(in)::association
  character(*),intent(in)::name
  integer(id),intent(in)::i
  real(rp),intent(out)::value
  logical,intent(out)::ok
  real(c_double) :: native_value

  value = 0.0_rp
  ok = .false.
  if (c_associated(this%GetInternalHandle())) then
   ok = c_ds_scalar(this%GetInternalHandle(), int(association,c_int), &
                    trim(name)//c_null_char, int(i,c_long_long), native_value) == 1
   if (ok) value = real(native_value, rp)
  end if
 end subroutine
 subroutine ds_point_default(this,i,xyz,ok)
  class(vtkDataSet),intent(in)::this
  integer(ip),intent(in)::i
  real(rp),intent(out)::xyz(3)
  logical,intent(out)::ok
  call this%ds_point(int(i,id),xyz,ok)
 end subroutine
 subroutine ds_scalar_default(this,association,name,i,value,ok)
  class(vtkDataSet),intent(in)::this
  integer(ip),intent(in)::association,i
  character(*),intent(in)::name
  real(rp),intent(out)::value
  logical,intent(out)::ok
  call this%ds_scalar(association,name,int(i,id),value,ok)
 end subroutine
end module
