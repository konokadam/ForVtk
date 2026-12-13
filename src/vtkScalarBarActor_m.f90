module vtkScalarBarActor_m
    use vtk_precision_m, only: ip
    use iso_c_binding, only: c_ptr,c_int,c_char,c_null_char,c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkLookupTable_m, only: vtkLookupTable
    use vtkDoubleArray_m, only: vtkDoubleArray
    use iso_c_binding, only: c_null_ptr
    implicit none
    private
    public :: vtkScalarBarActor
    type, extends(vtkObjectHandle) :: vtkScalarBarActor
    contains
        procedure :: New => bar_new
        procedure :: SetLookupTable => bar_lut
        procedure :: SetTitle => bar_title
        procedure :: SetNumberOfLabels => bar_labels
        procedure :: SetCustomLabels => set_custom
        procedure :: GetCustomLabels => get_custom
        procedure :: SetUseCustomLabels => set_use
        procedure :: GetUseCustomLabels => get_use
        procedure :: UseCustomLabelsOn => use_on
        procedure :: UseCustomLabelsOff => use_off
        procedure :: SetMaximumNumberOfColors => set_max_colors
        procedure :: GetMaximumNumberOfColors => get_max_colors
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

        subroutine set_custom_c(p, labels) bind(c, name="vtkScalarBarActor_SetCustomLabels")
            import :: c_ptr
            type(c_ptr), value :: p, labels
        end subroutine

        function get_custom_c(p) bind(c, name="vtkScalarBarActor_GetCustomLabels") result(value)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: value
        end function

        subroutine set_use_c(p, enabled) bind(c, name="vtkScalarBarActor_SetUseCustomLabels")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine

        function get_use_c(p) bind(c, name="vtkScalarBarActor_GetUseCustomLabels") result(value)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: value
        end function

        subroutine use_on_c(p) bind(c, name="vtkScalarBarActor_UseCustomLabelsOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine

        subroutine use_off_c(p) bind(c, name="vtkScalarBarActor_UseCustomLabelsOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine

        subroutine set_max_colors_c(p, count) bind(c, name="vtkScalarBarActor_SetMaximumNumberOfColors")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: count
        end subroutine

        function get_max_colors_c(p) bind(c, name="vtkScalarBarActor_GetMaximumNumberOfColors") result(value)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: value
        end function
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

    subroutine set_custom(this, labels)
        class(vtkScalarBarActor), intent(inout) :: this
        type(vtkDoubleArray), optional, intent(in) :: labels
        type(c_ptr) :: data

        data = c_null_ptr
        if (present(labels)) data = labels%GetInternalHandle()
        call set_custom_c(this%GetInternalHandle(), data)
        ! VTK keeps the enable flag independent of the array pointer.
        if (.not. c_associated(data)) call this%UseCustomLabelsOff()
    end subroutine

    subroutine get_custom(this, labels_out)
        class(vtkScalarBarActor), intent(in) :: this
        type(vtkDoubleArray), intent(inout) :: labels_out
        type(c_ptr) :: retained

        retained = get_custom_c(this%GetInternalHandle())
        call labels_out%AdoptInternalHandle(retained)
    end subroutine

    subroutine set_use(this, enabled)
        class(vtkScalarBarActor), intent(inout) :: this
        logical, intent(in) :: enabled

        call set_use_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_use(this) result(value)
        class(vtkScalarBarActor), intent(in) :: this
        logical :: value

        value = get_use_c(this%GetInternalHandle()) /= 0
    end function

    subroutine use_on(this)
        class(vtkScalarBarActor), intent(inout) :: this

        call use_on_c(this%GetInternalHandle())
    end subroutine

    subroutine use_off(this)
        class(vtkScalarBarActor), intent(inout) :: this

        call use_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_max_colors(this, count)
        class(vtkScalarBarActor), intent(inout) :: this
        integer(ip), intent(in) :: count

        call set_max_colors_c(this%GetInternalHandle(), int(count, c_int))
    end subroutine

    function get_max_colors(this) result(value)
        class(vtkScalarBarActor), intent(in) :: this
        integer(ip) :: value

        value = int(get_max_colors_c(this%GetInternalHandle()), ip)
    end function
end module
