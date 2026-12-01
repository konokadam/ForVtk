! ForVtk-specific helper; not a native VTK class API.
! RC2J-D interim helper API.  A general vtkUnsignedCharArray binding is a later step.
module ForVtkPLYRGB_m
use iso_c_binding,only:c_associated,c_int,c_signed_char,c_null_char
use vtkPolyData_m,only:vtkPolyData
use vtkPLYWriter_m,only:vtkPLYWriter
use vtk_ply_rgb_abi_m
implicit none
private
public :: ForVtkSetPointRGB,ForVtkGetPointRGB,ForVtkSetPLYColorArray
contains
subroutine ForVtkSetPointRGB(mesh,rgb,ok)
 type(vtkPolyData),intent(inout)::mesh
 integer(c_signed_char),intent(in)::rgb(:,:)
 logical,intent(out)::ok
 ok=.false.
 if(size(rgb,1)/=3.or.size(rgb,2)<1)return
 if(.not.c_associated(mesh%GetInternalHandle()))return
 ok=jd_poly_set_rgb(mesh%GetInternalHandle(),rgb,int(size(rgb,2),c_int))==1
end subroutine
subroutine ForVtkGetPointRGB(mesh,rgb,ok)
 type(vtkPolyData),intent(in)::mesh
 integer(c_signed_char),intent(out)::rgb(:,:)
 logical,intent(out)::ok
 ok=.false.
 if(size(rgb,1)/=3.or.size(rgb,2)<1)return
 if(.not.c_associated(mesh%GetInternalHandle()))return
 ok=jd_poly_get_rgb(mesh%GetInternalHandle(),rgb,int(size(rgb,2),c_int))==1
end subroutine
subroutine ForVtkSetPLYColorArray(writer,name)
 type(vtkPLYWriter),intent(inout)::writer
 character(*),intent(in)::name
 if(.not.c_associated(writer%GetInternalHandle()))return
 call jd_ply_set_array(writer%GetInternalHandle(),trim(name)//c_null_char)
 call jd_ply_color_default(writer%GetInternalHandle())
end subroutine
end module
