! ForVtk-specific helper; not a native VTK class API.
! supplemental procedural API: uses the existing vtkEnSightGoldReader class.
! 0-based part and tuple indexing; association 0=PointData, 1=CellData.
module ForVtkEnSightGoldVariables_m
 use iso_c_binding, only: c_int,c_double,c_null_char,c_associated
 use vtkEnSightGoldReader_m, only: vtkEnSightGoldReader
 use vtk_ensight_variables_abi_m
 use vtk_precision_m, only: rp, ip
 implicit none
 private
 public :: ForVtkGetPartCount,ForVtkGetPartInfo,ForVtkGetScalarValue
contains
 function ForVtkGetPartCount(reader) result(n)
 type(vtkEnSightGoldReader),intent(in)::reader
 integer(ip)::n
 n=-1
 if(c_associated(reader%GetInternalHandle())) n=int(es_part_count(reader%GetInternalHandle()),ip)
 end function
 subroutine ForVtkGetPartInfo(reader,i,np,nc,x0,ok)
 type(vtkEnSightGoldReader),intent(in)::reader
 integer(ip),intent(in)::i
 integer(ip),intent(out)::np,nc
 real(rp),intent(out)::x0
 logical,intent(out)::ok
 integer(c_int)::a,b
 real(c_double)::native_x0
 np=0;nc=0;x0=0;ok=.false.
 if(.not.c_associated(reader%GetInternalHandle()))return
 ok=es_part_info(reader%GetInternalHandle(),int(i,c_int),a,b,native_x0)==1
 if(ok)then
 np=int(a,ip);nc=int(b,ip)
 x0=real(native_x0,rp)
 endif
 end subroutine
 subroutine ForVtkGetScalarValue(reader,i,association,name,tuple,value,ok)
 type(vtkEnSightGoldReader),intent(in)::reader
 integer(ip),intent(in)::i,association,tuple
 character(*),intent(in)::name
 real(rp),intent(out)::value
 logical,intent(out)::ok
 real(c_double)::native_value
 value=0.0_rp;ok=.false.
 if(.not.c_associated(reader%GetInternalHandle()))return
 ok=es_scalar(reader%GetInternalHandle(),int(i,c_int),int(association,c_int), &
   trim(name)//c_null_char,int(tuple,c_int),native_value)==1
 if(ok) value=real(native_value,rp)
 end subroutine
end module
