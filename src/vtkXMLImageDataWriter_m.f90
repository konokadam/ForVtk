module vtkXMLImageDataWriter_m
use vtk_structured_common_m
use vtkImageData_m,only:vtkImageData
use ForVtkObjectHandleABI_m, only: c_struct_writer_new
use iso_c_binding,only:c_int
implicit none
private
public :: vtkXMLImageDataWriter
type,extends(vtkStructuredWriterBase)::vtkXMLImageDataWriter
contains
procedure :: New => new_obj
procedure :: SetInputData => set_input
end type
contains
subroutine new_obj(this)
class(vtkXMLImageDataWriter),intent(inout)::this
this%kind=1_c_int
call this%AdoptInternalHandle(c_struct_writer_new(this%kind))
end subroutine
subroutine set_input(this,g)
class(vtkXMLImageDataWriter),intent(inout)::this
type(vtkImageData),intent(in)::g
call this%SetInputHandle(g%GetInternalHandle())
end subroutine
end module
