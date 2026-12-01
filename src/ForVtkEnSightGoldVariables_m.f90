! ForVtk-specific helper; not a native VTK class API.
! RC2L-C2 supplemental procedural API: uses the existing vtkEnSightGoldReader class.
! 0-based part and tuple indexing; association 0=PointData, 1=CellData.
module ForVtkEnSightGoldVariables_m
 use iso_c_binding, only: c_int,c_double,c_null_char,c_associated
 use vtkEnSightGoldReader_m, only: vtkEnSightGoldReader
 use vtk_ensight_variables_abi_m
 implicit none
 private
 public :: ForVtkGetPartCount,ForVtkGetPartInfo,ForVtkGetScalarValue
contains
 function ForVtkGetPartCount(reader) result(n)
 type(vtkEnSightGoldReader),intent(in)::reader
 integer::n
 n=-1
 if(c_associated(reader%GetInternalHandle())) n=int(es_part_count(reader%GetInternalHandle()))
 end function
 subroutine ForVtkGetPartInfo(reader,i,np,nc,x0,ok)
 type(vtkEnSightGoldReader),intent(in)::reader
 integer,intent(in)::i
 integer,intent(out)::np,nc
 real(c_double),intent(out)::x0
 logical,intent(out)::ok
 integer(c_int)::a,b
 np=0;nc=0;x0=0;ok=.false.
 if(.not.c_associated(reader%GetInternalHandle()))return
 ok=es_part_info(reader%GetInternalHandle(),int(i,c_int),a,b,x0)==1
 if(ok)then
 np=int(a);nc=int(b)
 endif
 end subroutine
 subroutine ForVtkGetScalarValue(reader,i,association,name,tuple,value,ok)
 type(vtkEnSightGoldReader),intent(in)::reader
 integer,intent(in)::i,association,tuple
 character(*),intent(in)::name
 real(c_double),intent(out)::value
 logical,intent(out)::ok
 value=0;ok=.false.
 if(.not.c_associated(reader%GetInternalHandle()))return
 ok=es_scalar(reader%GetInternalHandle(),int(i,c_int),int(association,c_int), &
   trim(name)//c_null_char,int(tuple,c_int),value)==1
 end subroutine
end module
