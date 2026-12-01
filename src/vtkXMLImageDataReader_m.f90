module vtkXMLImageDataReader_m
use vtk_structured_common_m
use vtkImageData_m,only:vtkImageData
use ForVtkObjectHandleABI_m, only: c_struct_reader_new
use iso_c_binding,only:c_int
implicit none
private
public :: vtkXMLImageDataReader
type,extends(vtkStructuredReaderBase)::vtkXMLImageDataReader
contains
procedure :: New => new_obj
procedure :: GetOutput => get_output
end type
contains
subroutine new_obj(this)
class(vtkXMLImageDataReader),intent(inout)::this
this%kind=1_c_int
call this%AdoptInternalHandle(c_struct_reader_new(this%kind))
end subroutine
subroutine get_output(this,g)
class(vtkXMLImageDataReader),intent(in)::this
type(vtkImageData),intent(inout)::g
call g%Delete()
call g%AdoptInternalHandle(this%GetOutputHandle())
g%kind=1_c_int
end subroutine
end module
