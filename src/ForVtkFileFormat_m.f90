! ForVtk-specific helper: not part of the native VTK API.
! Centralizes file-extension recognition to avoid truncation regressions.
module ForVtk_file_format_m
 implicit none
 private
 integer, parameter, public :: ForVtk_FORMAT_UNKNOWN=0
 integer, parameter, public :: ForVtk_FORMAT_VTU=1
 integer, parameter, public :: ForVtk_FORMAT_VTP=2
 public :: ForVtk_detect_file_format
contains
 pure integer function ForVtk_detect_file_format(path) result(format)
  character(*), intent(in) :: path
  character(4) :: ext
  integer :: n,i,k
  format=ForVtk_FORMAT_UNKNOWN
  n=len_trim(path)
  if(n<4) return
  ext=path(n-3:n)
  do i=1,4
   k=iachar(ext(i:i))
   if(k>=65.and.k<=90) ext(i:i)=achar(k+32)
  end do
  select case(ext)
  case('.vtu')
   format=ForVtk_FORMAT_VTU
  case('.vtp')
   format=ForVtk_FORMAT_VTP
  end select
 end function
end module
