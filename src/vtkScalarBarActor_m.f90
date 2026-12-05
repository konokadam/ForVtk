module vtkScalarBarActor_m
    use vtk_precision_m, only: ip
    use iso_c_binding, only: c_ptr,c_int,c_char,c_null_char,c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkLookupTable_m, only: vtkLookupTable
    implicit none
    private
    public :: vtkScalarBarActor
    type, extends(vtkObjectHandle) :: vtkScalarBarActor
    contains
        procedure :: New => bar_new
        procedure :: SetLookupTable => bar_lut
        procedure :: SetTitle => bar_title
        procedure :: SetNumberOfLabels => bar_labels
    end type
    interface
        function new_c() bind(c,name='fv_c2_bar_new') result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine lut_c(b,l) bind(c,name='fv_c2_bar_lut')
            import c_ptr
            type(c_ptr),value :: b,l
        end subroutine
        subroutine title_c(b,s) bind(c,name='fv_c2_bar_title')
            import c_ptr,c_char
            type(c_ptr),value :: b
            character(c_char),intent(in) :: s(*)
        end subroutine
        subroutine labels_c(b,n) bind(c,name='fv_c2_bar_labels')
            import c_ptr,c_int
            type(c_ptr),value :: b
            integer(c_int),value :: n
        end subroutine
    end interface
contains
    subroutine bar_new(this)
        class(vtkScalarBarActor),intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine
    subroutine bar_lut(this,lut)
        class(vtkScalarBarActor),intent(inout) :: this
        type(vtkLookupTable),intent(in) :: lut
        if(c_associated(this%GetInternalHandle())) call lut_c(this%GetInternalHandle(),lut%GetInternalHandle())
    end subroutine
    subroutine bar_title(this,title)
        class(vtkScalarBarActor),intent(inout) :: this
        character(*),intent(in) :: title
        if(c_associated(this%GetInternalHandle())) call title_c(this%GetInternalHandle(),trim(title)//c_null_char)
    end subroutine
    subroutine bar_labels(this,n)
        class(vtkScalarBarActor),intent(inout) :: this
        integer(ip),intent(in) :: n
        if(c_associated(this%GetInternalHandle())) call labels_c(this%GetInternalHandle(),int(n,c_int))
    end subroutine
end module
