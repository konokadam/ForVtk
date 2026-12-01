! ForVtk-specific convenience helper, NOT a native VTK API.
! Format recognition only; does not claim to read or validate XML contents.
module ForVtk_structured_format_m
 implicit none
 private
 integer, parameter, public :: ForVtk_FORMAT_UNKNOWN=0
 integer, parameter, public :: ForVtk_FORMAT_VTI=1
 integer, parameter, public :: ForVtk_FORMAT_VTR=2
 integer, parameter, public :: ForVtk_FORMAT_VTS=3
 public :: ForVtk_detect_structured_format, ForVtk_structured_format_name
contains
 pure integer function ForVtk_detect_structured_format(path) result(fmt)
  character(*),intent(in) :: path
  character(len=len_trim(path)) :: lower
  integer :: i,c,n
  fmt=ForVtk_FORMAT_UNKNOWN
  n=len_trim(path)
  if(n<4) return
  lower=trim(adjustl(path))
  do i=1,len(lower)
   c=iachar(lower(i:i))
   if(c>=65.and.c<=90) lower(i:i)=achar(c+32)
  end do
  select case(lower(n-3:n))
  case('.vti')
   fmt=ForVtk_FORMAT_VTI
  case('.vtr')
   fmt=ForVtk_FORMAT_VTR
  case('.vts')
   fmt=ForVtk_FORMAT_VTS
  end select
 end function
 pure function ForVtk_structured_format_name(fmt) result(name)
  integer,intent(in) :: fmt
  character(len=20) :: name
  select case(fmt)
  case(ForVtk_FORMAT_VTI)
   name='ImageData'
  case(ForVtk_FORMAT_VTR)
   name='RectilinearGrid'
  case(ForVtk_FORMAT_VTS)
   name='StructuredGrid'
  case default
   name='Unknown'
  end select
 end function
end module
