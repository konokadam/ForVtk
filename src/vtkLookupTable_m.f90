module vtkLookupTable_m
    use iso_c_binding, only: c_ptr, c_double, c_int, c_associated
    use vtk_precision_m, only: rp, ip
    use vtkObjectHandle_m, only: vtkObjectHandle
    implicit none
    private
    public :: vtkLookupTable
    type, extends(vtkObjectHandle) :: vtkLookupTable
    contains
        procedure :: New => lut_new
        procedure :: SetRange => lut_range
        procedure :: SetHueRange => lut_hue_range
        procedure :: SetNumberOfTableValues => lut_table_count
        procedure :: SetTableValue => lut_table_value
        procedure :: GetTableValue => lut_get_table_value
        procedure :: GetRange => lut_get_range
        procedure :: GetColor => lut_get_color
        procedure :: GetOpacity => lut_get_opacity
        procedure :: Build => lut_build
    end type
    interface
        function new_c() bind(c,name='fv_c2_lut_new') result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine range_c(p,lo,hi) bind(c,name='fv_c2_lut_range')
            import c_ptr,c_double
            type(c_ptr),value :: p
            real(c_double),value :: lo,hi
        end subroutine
        subroutine hue_c(p,lo,hi) bind(c,name='vtkLookupTable_SetHueRange')
            import c_ptr,c_double
            type(c_ptr),value :: p
            real(c_double),value :: lo,hi
        end subroutine
        subroutine table_count_c(p, n) bind(c,name='vtkLookupTable_SetNumberOfTableValues')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: n
        end subroutine
        subroutine table_value_c(p, i, r, g, b, a) bind(c,name='vtkLookupTable_SetTableValue')
            import c_ptr, c_int, c_double
            type(c_ptr), value :: p
            integer(c_int), value :: i
            real(c_double), value :: r, g, b, a
        end subroutine
        subroutine get_table_value_c(p, i, rgba) bind(c,name='vtkLookupTable_GetTableValue')
            import c_ptr, c_int, c_double
            type(c_ptr), value :: p
            integer(c_int), value :: i
            real(c_double), intent(out) :: rgba(4)
        end subroutine
        subroutine get_range_c(p, range) bind(c,name='vtkLookupTable_GetRange')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: range(2)
        end subroutine
        subroutine get_color_c(p, value, rgb) bind(c,name='vtkLookupTable_GetColor')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: value
            real(c_double), intent(out) :: rgb(3)
        end subroutine
        function get_opacity_c(p, value) bind(c,name='vtkLookupTable_GetOpacity') result(opacity)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: value
            real(c_double) :: opacity
        end function
        subroutine build_c(p) bind(c,name='fv_c2_lut_build')
            import c_ptr
            type(c_ptr),value :: p
        end subroutine
    end interface
contains
    subroutine lut_new(this)
        class(vtkLookupTable),intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine
    subroutine lut_range(this,lo,hi)
        class(vtkLookupTable),intent(inout) :: this
        real(rp),intent(in) :: lo,hi
        if(c_associated(this%GetInternalHandle())) call range_c(this%GetInternalHandle(), real(lo,c_double), real(hi,c_double))
    end subroutine
    subroutine lut_hue_range(this,lo,hi)
        class(vtkLookupTable),intent(inout) :: this
        real(rp),intent(in) :: lo,hi
        if(c_associated(this%GetInternalHandle())) call hue_c(this%GetInternalHandle(), real(lo,c_double), real(hi,c_double))
    end subroutine
    subroutine lut_table_count(this, n)
        class(vtkLookupTable), intent(inout) :: this
        integer(ip), intent(in) :: n
        if (c_associated(this%GetInternalHandle()) .and. n > 0) &
            call table_count_c(this%GetInternalHandle(), int(n, c_int))
    end subroutine

    subroutine lut_table_value(this, i, r, g, b, a)
        class(vtkLookupTable), intent(inout) :: this
        integer(ip), intent(in) :: i
        real(rp), intent(in) :: r, g, b, a
        if (c_associated(this%GetInternalHandle()) .and. i >= 0) &
            call table_value_c(this%GetInternalHandle(), int(i, c_int), &
                real(r,c_double), real(g,c_double), real(b,c_double), real(a,c_double))
    end subroutine

    subroutine lut_get_table_value(this, i, rgba)
        class(vtkLookupTable), intent(in) :: this
        integer(ip), intent(in) :: i
        real(rp), intent(out) :: rgba(4)
        real(c_double) :: native_rgba(4)
        rgba = 0.0_rp
        if (c_associated(this%GetInternalHandle()) .and. i >= 0) then
            call get_table_value_c(this%GetInternalHandle(), int(i, c_int), native_rgba)
            rgba = real(native_rgba, rp)
        end if
    end subroutine

    subroutine lut_get_range(this, range)
        class(vtkLookupTable), intent(in) :: this
        real(rp), intent(out) :: range(2)
        real(c_double) :: native_range(2)
        range = 0.0_rp
        if (c_associated(this%GetInternalHandle())) then
            call get_range_c(this%GetInternalHandle(), native_range)
            range = real(native_range, rp)
        end if
    end subroutine

    subroutine lut_get_color(this, value, rgb)
        class(vtkLookupTable), intent(in) :: this
        real(rp), intent(in) :: value
        real(rp), intent(out) :: rgb(3)
        real(c_double) :: native_rgb(3)

        rgb = 0.0_rp
        if (c_associated(this%GetInternalHandle())) then
            call get_color_c(this%GetInternalHandle(), real(value,c_double), native_rgb)
            rgb = real(native_rgb, rp)
        end if
    end subroutine

    function lut_get_opacity(this, value) result(opacity)
        class(vtkLookupTable), intent(in) :: this
        real(rp), intent(in) :: value
        real(rp) :: opacity

        opacity = 0.0_rp
        if (c_associated(this%GetInternalHandle())) then
            opacity = real(get_opacity_c(this%GetInternalHandle(), real(value,c_double)), rp)
        end if
    end function

    subroutine lut_build(this)
        class(vtkLookupTable),intent(inout) :: this
        if(c_associated(this%GetInternalHandle())) call build_c(this%GetInternalHandle())
    end subroutine
end module
