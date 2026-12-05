! ForVtk-specific convenience API, not an original VTK API.
module ForVtk_structured_scalar_m
 use iso_c_binding, only: c_char,c_null_char,c_int,c_double
 use ForVtk_structured_format_m, only: ForVtk_detect_structured_format,ForVtk_FORMAT_UNKNOWN
 use vtk_precision_m, only: rp
 implicit none
 private
 public :: ForVtk_probe_structured_scalar_array
 interface
  integer(c_int) function native_scalar(path,fmt,assoc,idx,name,capacity,minimum,maximum) &
   bind(C,name='ForVtk_probe_structured_scalar')
   import :: c_char,c_int,c_double
   character(c_char),intent(in) :: path(*)
   integer(c_int),value :: fmt,assoc,idx,capacity
   character(c_char),intent(out) :: name(*)
   real(c_double),intent(out) :: minimum,maximum
  end function
 end interface
contains
 subroutine ForVtk_probe_structured_scalar_array(path,association,index,ok,name,minimum,maximum)
  character(*),intent(in) :: path
  integer,intent(in) :: association,index ! 1=PointData, 2=CellData; 0-based index
  logical,intent(out) :: ok
  character(*),intent(out) :: name
  real(rp),intent(out) :: minimum,maximum
  real(c_double) :: native_minimum, native_maximum
  character(c_char) :: buffer(256)
  integer(c_int) :: fmt,rc
  integer :: i
  name='';minimum=0.0_rp;maximum=0.0_rp;ok=.false.
  if(len_trim(path)==0.or.index<0.or.(association/=1.and.association/=2))return
  fmt=int(ForVtk_detect_structured_format(trim(path)),c_int)
  if(fmt==ForVtk_FORMAT_UNKNOWN)return
  buffer=c_null_char
  rc=native_scalar(trim(path)//c_null_char,fmt,int(association,c_int),int(index,c_int), &
   buffer,int(size(buffer),c_int),native_minimum,native_maximum)
  if(rc/=1)return
  minimum=real(native_minimum,rp)
  maximum=real(native_maximum,rp)
  do i=1,min(len(name),size(buffer))
   if(buffer(i)==c_null_char)exit
   name(i:i)=buffer(i)
  enddo
  ok=.true.
 end subroutine
end module
