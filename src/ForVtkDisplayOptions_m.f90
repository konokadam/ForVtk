! ForVtk-specific convenience additions, not native VTK APIs.
module ForVtk_display_options_m
 implicit none
 private
 public :: ForVtk_valid_display_mode, ForVtk_display_flags
contains
 pure logical function ForVtk_valid_display_mode(mode)
 integer,intent(in)::mode
 ForVtk_valid_display_mode=mode>=1.and.mode<=3
 end function
 pure subroutine ForVtk_display_flags(mode,wireframe,edges,ok)
 integer,intent(in)::mode
 logical,intent(out)::wireframe,edges,ok
 ok=ForVtk_valid_display_mode(mode)
 wireframe=ok.and.mode==2
 edges=ok.and.mode==3
 end subroutine
end module
