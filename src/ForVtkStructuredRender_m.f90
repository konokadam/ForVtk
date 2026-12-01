! ForVtk-specific convenience wrapper, not a native VTK class/method.
module ForVtk_structured_render_m
 use iso_c_binding, only: c_char,c_int,c_null_char
 implicit none
 private
 public :: ForVtk_render_structured_geometry
 interface
  function native_render(path,fmt,display) bind(c,name='ForVtk_render_structured_geometry') result(ok)
   import :: c_char,c_int
   character(kind=c_char),intent(in) :: path(*)
   integer(c_int),value :: fmt,display
   integer(c_int) :: ok
  end function
 end interface
contains
 logical function ForVtk_render_structured_geometry(path,fmt,display) result(ok)
  character(len=*),intent(in) :: path
  integer,intent(in) :: fmt,display
  ok = native_render(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int)) /= 0
 end function
end module
