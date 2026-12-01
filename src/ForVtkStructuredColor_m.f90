! ForVtk-specific convenience wrapper, not a native VTK class/method.
module ForVtk_structured_color_m
 use iso_c_binding, only: c_char,c_int,c_null_char
 implicit none
 private
 public :: ForVtk_render_structured_color
 interface
  function native_render(path,fmt,display,association,index) bind(c,name='ForVtk_render_structured_color') result(ok)
   import :: c_char,c_int
   character(kind=c_char),intent(in) :: path(*)
   integer(c_int),value :: fmt,display,association,index
   integer(c_int) :: ok
  end function
 end interface
contains
 logical function ForVtk_render_structured_color(path,fmt,display,association,index) result(ok)
  character(len=*),intent(in) :: path
  integer,intent(in) :: fmt,display,association,index
  ok = native_render(trim(path)//c_null_char,int(fmt,c_int),int(display,c_int),int(association,c_int),int(index,c_int)) /= 0
 end function
end module
