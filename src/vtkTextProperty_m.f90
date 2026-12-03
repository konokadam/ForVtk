module vtkTextProperty_m
    use iso_c_binding, only: c_ptr, c_double, c_int, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtk_precision_m, only: rp, ip
    implicit none
    private
    public :: vtkTextProperty

    type, extends(vtkObjectHandle) :: vtkTextProperty
    contains
        procedure :: New => make
        procedure :: SetColor => set_color
        procedure :: GetColor => get_color
        procedure :: SetBackgroundColor => set_backgroundcolor
        procedure :: GetBackgroundColor => get_backgroundcolor
        procedure :: SetOpacity => set_opacity
        procedure :: GetOpacity => get_opacity
        procedure :: SetBackgroundOpacity => set_backgroundopacity
        procedure :: GetBackgroundOpacity => get_backgroundopacity
        procedure :: SetFontSize => set_fontsize
        procedure :: GetFontSize => get_fontsize
        procedure :: SetBold => set_bold
        procedure :: GetBold => get_bold
        procedure :: BoldOn => bold_on
        procedure :: BoldOff => bold_off
        procedure :: SetItalic => set_italic
        procedure :: GetItalic => get_italic
        procedure :: ItalicOn => italic_on
        procedure :: ItalicOff => italic_off
        procedure :: SetShadow => set_shadow
        procedure :: GetShadow => get_shadow
        procedure :: ShadowOn => shadow_on
        procedure :: ShadowOff => shadow_off
        procedure :: SetOrientation => set_orientation
        procedure :: GetOrientation => get_orientation
        procedure :: SetLineSpacing => set_linespacing
        procedure :: GetLineSpacing => get_linespacing
        procedure :: SetFontFamily => setfontfamily
        procedure :: GetFontFamily => getfontfamily
        procedure :: SetFontFamilyToArial => setfontfamilytoarial
        procedure :: SetFontFamilyToCourier => setfontfamilytocourier
        procedure :: SetFontFamilyToTimes => setfontfamilytotimes
        procedure :: SetJustification => setjustification
        procedure :: GetJustification => getjustification
        procedure :: SetJustificationToLeft => setjustificationtoleft
        procedure :: SetJustificationToCentered => setjustificationtocentered
        procedure :: SetJustificationToRight => setjustificationtoright
        procedure :: SetVerticalJustification => setverticaljustification
        procedure :: GetVerticalJustification => getverticaljustification
        procedure :: SetVerticalJustificationToBottom => setverticaljustificationtobottom
        procedure :: SetVerticalJustificationToCentered => setverticaljustificationtocentered
        procedure :: SetVerticalJustificationToTop => setverticaljustificationtotop
    end type

    interface
        function new_c() bind(c, name="vtkTextProperty_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine set_color_c(p,v) bind(c, name="vtkTextProperty_SetColor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_color_c(p,v) bind(c, name="vtkTextProperty_GetColor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_backgroundcolor_c(p,v) bind(c, name="vtkTextProperty_SetBackgroundColor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_backgroundcolor_c(p,v) bind(c, name="vtkTextProperty_GetBackgroundColor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_opacity_c(p,v) bind(c, name="vtkTextProperty_SetOpacity")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_opacity_c(p) bind(c, name="vtkTextProperty_GetOpacity") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_backgroundopacity_c(p,v) bind(c, name="vtkTextProperty_SetBackgroundOpacity")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_backgroundopacity_c(p) bind(c, name="vtkTextProperty_GetBackgroundOpacity") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_fontsize_c(p,v) bind(c, name="vtkTextProperty_SetFontSize")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_fontsize_c(p) bind(c, name="vtkTextProperty_GetFontSize") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_bold_c(p,v) bind(c, name="vtkTextProperty_SetBold")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_bold_c(p) bind(c, name="vtkTextProperty_GetBold") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_italic_c(p,v) bind(c, name="vtkTextProperty_SetItalic")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_italic_c(p) bind(c, name="vtkTextProperty_GetItalic") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_shadow_c(p,v) bind(c, name="vtkTextProperty_SetShadow")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_shadow_c(p) bind(c, name="vtkTextProperty_GetShadow") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_orientation_c(p,v) bind(c, name="vtkTextProperty_SetOrientation")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_orientation_c(p) bind(c, name="vtkTextProperty_GetOrientation") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_linespacing_c(p,v) bind(c, name="vtkTextProperty_SetLineSpacing")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_linespacing_c(p) bind(c, name="vtkTextProperty_GetLineSpacing") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine setfontfamily_c(p,v) bind(c, name="vtkTextProperty_SetFontFamily")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function getfontfamily_c(p) bind(c, name="vtkTextProperty_GetFontFamily") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine setfontfamilytoarial_c(p) bind(c, name="vtkTextProperty_SetFontFamilyToArial")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine setfontfamilytocourier_c(p) bind(c, name="vtkTextProperty_SetFontFamilyToCourier")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine setfontfamilytotimes_c(p) bind(c, name="vtkTextProperty_SetFontFamilyToTimes")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine setjustification_c(p,v) bind(c, name="vtkTextProperty_SetJustification")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function getjustification_c(p) bind(c, name="vtkTextProperty_GetJustification") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine setjustificationtoleft_c(p) bind(c, name="vtkTextProperty_SetJustificationToLeft")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine setjustificationtocentered_c(p) bind(c, name="vtkTextProperty_SetJustificationToCentered")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine setjustificationtoright_c(p) bind(c, name="vtkTextProperty_SetJustificationToRight")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine setverticaljustification_c(p,v) bind(c, name="vtkTextProperty_SetVerticalJustification")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function getverticaljustification_c(p) bind(c, name="vtkTextProperty_GetVerticalJustification") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine setverticaljustificationtobottom_c(p) bind(c, name="vtkTextProperty_SetVerticalJustificationToBottom")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine setverticaljustificationtocentered_c(p) bind(c, name="vtkTextProperty_SetVerticalJustificationToCentered")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine setverticaljustificationtotop_c(p) bind(c, name="vtkTextProperty_SetVerticalJustificationToTop")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
    end interface
contains
    subroutine make(this)
        class(vtkTextProperty), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine set_color(this,v)
        class(vtkTextProperty), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        call set_color_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_color(this,v)
        class(vtkTextProperty), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        call get_color_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_backgroundcolor(this,v)
        class(vtkTextProperty), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        call set_backgroundcolor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_backgroundcolor(this,v)
        class(vtkTextProperty), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        call get_backgroundcolor_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_opacity(this,v)
        class(vtkTextProperty), intent(inout) :: this
        real(rp), intent(in) :: v
        call set_opacity_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function get_opacity(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = real(get_opacity_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_backgroundopacity(this,v)
        class(vtkTextProperty), intent(inout) :: this
        real(rp), intent(in) :: v
        call set_backgroundopacity_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function get_backgroundopacity(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = real(get_backgroundopacity_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_fontsize(this,v)
        class(vtkTextProperty), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_fontsize_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_fontsize(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = int(get_fontsize_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_bold(this,v)
        class(vtkTextProperty), intent(inout) :: this
        logical, intent(in) :: v
        call set_bold_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_bold(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = get_bold_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine bold_on(this)
        class(vtkTextProperty), intent(inout) :: this
        call this%SetBold(.true.)
    end subroutine

    subroutine bold_off(this)
        class(vtkTextProperty), intent(inout) :: this
        call this%SetBold(.false.)
    end subroutine

    subroutine set_italic(this,v)
        class(vtkTextProperty), intent(inout) :: this
        logical, intent(in) :: v
        call set_italic_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_italic(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = get_italic_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine italic_on(this)
        class(vtkTextProperty), intent(inout) :: this
        call this%SetItalic(.true.)
    end subroutine

    subroutine italic_off(this)
        class(vtkTextProperty), intent(inout) :: this
        call this%SetItalic(.false.)
    end subroutine

    subroutine set_shadow(this,v)
        class(vtkTextProperty), intent(inout) :: this
        logical, intent(in) :: v
        call set_shadow_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_shadow(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = get_shadow_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine shadow_on(this)
        class(vtkTextProperty), intent(inout) :: this
        call this%SetShadow(.true.)
    end subroutine

    subroutine shadow_off(this)
        class(vtkTextProperty), intent(inout) :: this
        call this%SetShadow(.false.)
    end subroutine

    subroutine set_orientation(this,v)
        class(vtkTextProperty), intent(inout) :: this
        real(rp), intent(in) :: v
        call set_orientation_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function get_orientation(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = real(get_orientation_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_linespacing(this,v)
        class(vtkTextProperty), intent(inout) :: this
        real(rp), intent(in) :: v
        call set_linespacing_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function get_linespacing(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = real(get_linespacing_c(this%GetInternalHandle()),rp)
    end function

    subroutine setfontfamily(this,v)
        class(vtkTextProperty), intent(inout) :: this
        integer(ip), intent(in) :: v
        call setfontfamily_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function getfontfamily(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = int(getfontfamily_c(this%GetInternalHandle()),ip)
    end function

    subroutine setfontfamilytoarial(this)
        class(vtkTextProperty), intent(inout) :: this
        call setfontfamilytoarial_c(this%GetInternalHandle())
    end subroutine

    subroutine setfontfamilytocourier(this)
        class(vtkTextProperty), intent(inout) :: this
        call setfontfamilytocourier_c(this%GetInternalHandle())
    end subroutine

    subroutine setfontfamilytotimes(this)
        class(vtkTextProperty), intent(inout) :: this
        call setfontfamilytotimes_c(this%GetInternalHandle())
    end subroutine

    subroutine setjustification(this,v)
        class(vtkTextProperty), intent(inout) :: this
        integer(ip), intent(in) :: v
        call setjustification_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function getjustification(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = int(getjustification_c(this%GetInternalHandle()),ip)
    end function

    subroutine setjustificationtoleft(this)
        class(vtkTextProperty), intent(inout) :: this
        call setjustificationtoleft_c(this%GetInternalHandle())
    end subroutine

    subroutine setjustificationtocentered(this)
        class(vtkTextProperty), intent(inout) :: this
        call setjustificationtocentered_c(this%GetInternalHandle())
    end subroutine

    subroutine setjustificationtoright(this)
        class(vtkTextProperty), intent(inout) :: this
        call setjustificationtoright_c(this%GetInternalHandle())
    end subroutine

    subroutine setverticaljustification(this,v)
        class(vtkTextProperty), intent(inout) :: this
        integer(ip), intent(in) :: v
        call setverticaljustification_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function getverticaljustification(this) result(v)
        class(vtkTextProperty), intent(in) :: this
        v = int(getverticaljustification_c(this%GetInternalHandle()),ip)
    end function

    subroutine setverticaljustificationtobottom(this)
        class(vtkTextProperty), intent(inout) :: this
        call setverticaljustificationtobottom_c(this%GetInternalHandle())
    end subroutine

    subroutine setverticaljustificationtocentered(this)
        class(vtkTextProperty), intent(inout) :: this
        call setverticaljustificationtocentered_c(this%GetInternalHandle())
    end subroutine

    subroutine setverticaljustificationtotop(this)
        class(vtkTextProperty), intent(inout) :: this
        call setverticaljustificationtotop_c(this%GetInternalHandle())
    end subroutine
end module
