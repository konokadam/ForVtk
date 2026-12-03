module vtkAxisActor2D_m
    use iso_c_binding, only: c_ptr, c_double, c_int, c_associated, c_char, c_null_char
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtk_precision_m, only: rp, ip
    use vtkTextProperty_m, only: vtkTextProperty
    implicit none
    private
    public :: vtkAxisActor2D
    type, extends(vtkObjectHandle) :: vtkAxisActor2D
    contains
        procedure :: New => make
        procedure :: SetPoint1 => set_point1
        procedure :: GetPoint1 => get_point1
        procedure :: SetPoint2 => set_point2
        procedure :: GetPoint2 => get_point2
        procedure :: SetRange => set_range
        procedure :: GetRange => get_range
        procedure :: SetRulerDistance => set_rulerdistance
        procedure :: GetRulerDistance => get_rulerdistance
        procedure :: SetNumberOfLabels => set_numberoflabels
        procedure :: GetNumberOfLabels => get_numberoflabels
        procedure :: SetNumberOfMinorTicks => set_numberofminorticks
        procedure :: GetNumberOfMinorTicks => get_numberofminorticks
        procedure :: SetTickLength => set_ticklength
        procedure :: GetTickLength => get_ticklength
        procedure :: SetMinorTickLength => set_minorticklength
        procedure :: GetMinorTickLength => get_minorticklength
        procedure :: SetTickOffset => set_tickoffset
        procedure :: GetTickOffset => get_tickoffset
        procedure :: SetPrecision => set_precision
        procedure :: GetPrecision => get_precision
        procedure :: SetNotation => set_notation
        procedure :: GetNotation => get_notation
        procedure :: SetRulerMode => set_rulermode
        procedure :: GetRulerMode => get_rulermode
        procedure :: RulerModeOn => rulermode_on
        procedure :: RulerModeOff => rulermode_off
        procedure :: SetAdjustLabels => set_adjustlabels
        procedure :: GetAdjustLabels => get_adjustlabels
        procedure :: AdjustLabelsOn => adjustlabels_on
        procedure :: AdjustLabelsOff => adjustlabels_off
        procedure :: SetSnapLabelsToGrid => set_snaplabelstogrid
        procedure :: GetSnapLabelsToGrid => get_snaplabelstogrid
        procedure :: SnapLabelsToGridOn => snaplabelstogrid_on
        procedure :: SnapLabelsToGridOff => snaplabelstogrid_off
        procedure :: SetSkipFirstTick => set_skipfirsttick
        procedure :: GetSkipFirstTick => get_skipfirsttick
        procedure :: SkipFirstTickOn => skipfirsttick_on
        procedure :: SkipFirstTickOff => skipfirsttick_off
        procedure :: SetAxisVisibility => set_axisvisibility
        procedure :: GetAxisVisibility => get_axisvisibility
        procedure :: AxisVisibilityOn => axisvisibility_on
        procedure :: AxisVisibilityOff => axisvisibility_off
        procedure :: SetTickVisibility => set_tickvisibility
        procedure :: GetTickVisibility => get_tickvisibility
        procedure :: TickVisibilityOn => tickvisibility_on
        procedure :: TickVisibilityOff => tickvisibility_off
        procedure :: SetLabelVisibility => set_labelvisibility
        procedure :: GetLabelVisibility => get_labelvisibility
        procedure :: LabelVisibilityOn => labelvisibility_on
        procedure :: LabelVisibilityOff => labelvisibility_off
        procedure :: SetTitleVisibility => set_titlevisibility
        procedure :: GetTitleVisibility => get_titlevisibility
        procedure :: TitleVisibilityOn => titlevisibility_on
        procedure :: TitleVisibilityOff => titlevisibility_off
        procedure :: SetTitle => set_title
        procedure :: GetTitle => get_title
        procedure :: SetLabelFormat => set_labelformat
        procedure :: GetLabelFormat => get_labelformat
        procedure :: SetTitleTextProperty => set_titletextproperty
        procedure :: GetTitleTextProperty => get_titletextproperty
        procedure :: SetLabelTextProperty => set_labeltextproperty
        procedure :: GetLabelTextProperty => get_labeltextproperty
        procedure :: SetTitlePosition => set_titleposition
        procedure :: GetTitlePosition => get_titleposition
        procedure :: SetFontFactor => set_fontfactor
        procedure :: GetFontFactor => get_fontfactor
        procedure :: SetLabelFactor => set_labelfactor
        procedure :: GetLabelFactor => get_labelfactor
        procedure :: SetSizeFontRelativeToAxis => set_sizefontrelativetoaxis
        procedure :: GetSizeFontRelativeToAxis => get_sizefontrelativetoaxis
        procedure :: SizeFontRelativeToAxisOn => sizefontrelativetoaxis_on
        procedure :: SizeFontRelativeToAxisOff => sizefontrelativetoaxis_off
        procedure :: SetUseFontSizeFromProperty => set_usefontsizefromproperty
        procedure :: GetUseFontSizeFromProperty => get_usefontsizefromproperty
        procedure :: UseFontSizeFromPropertyOn => usefontsizefromproperty_on
        procedure :: UseFontSizeFromPropertyOff => usefontsizefromproperty_off
        procedure :: GetAdjustedRange => get_adjustedrange
        procedure :: GetAdjustedNumberOfLabels => get_adjustednumberoflabels
    end type
    interface
        function new_c() bind(c,name='vtkAxisActor2D_New') result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine set_point1_c(p,v) bind(c,name='vtkAxisActor2D_SetPoint1')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_point1_c(p,v) bind(c,name='vtkAxisActor2D_GetPoint1')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine set_point2_c(p,v) bind(c,name='vtkAxisActor2D_SetPoint2')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_point2_c(p,v) bind(c,name='vtkAxisActor2D_GetPoint2')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine set_range_c(p,v) bind(c,name='vtkAxisActor2D_SetRange')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_range_c(p,v) bind(c,name='vtkAxisActor2D_GetRange')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine set_rulerdistance_c(p,v) bind(c,name='vtkAxisActor2D_SetRulerDistance')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_rulerdistance_c(p) bind(c,name='vtkAxisActor2D_GetRulerDistance') result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_numberoflabels_c(p,v) bind(c,name='vtkAxisActor2D_SetNumberOfLabels')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_numberoflabels_c(p) bind(c,name='vtkAxisActor2D_GetNumberOfLabels') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_numberofminorticks_c(p,v) bind(c,name='vtkAxisActor2D_SetNumberOfMinorTicks')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_numberofminorticks_c(p) bind(c,name='vtkAxisActor2D_GetNumberOfMinorTicks') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_ticklength_c(p,v) bind(c,name='vtkAxisActor2D_SetTickLength')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_ticklength_c(p) bind(c,name='vtkAxisActor2D_GetTickLength') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_minorticklength_c(p,v) bind(c,name='vtkAxisActor2D_SetMinorTickLength')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_minorticklength_c(p) bind(c,name='vtkAxisActor2D_GetMinorTickLength') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_tickoffset_c(p,v) bind(c,name='vtkAxisActor2D_SetTickOffset')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_tickoffset_c(p) bind(c,name='vtkAxisActor2D_GetTickOffset') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_precision_c(p,v) bind(c,name='vtkAxisActor2D_SetPrecision')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_precision_c(p) bind(c,name='vtkAxisActor2D_GetPrecision') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_notation_c(p,v) bind(c,name='vtkAxisActor2D_SetNotation')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_notation_c(p) bind(c,name='vtkAxisActor2D_GetNotation') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_rulermode_c(p,v) bind(c,name='vtkAxisActor2D_SetRulerMode')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_rulermode_c(p) bind(c,name='vtkAxisActor2D_GetRulerMode') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_adjustlabels_c(p,v) bind(c,name='vtkAxisActor2D_SetAdjustLabels')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_adjustlabels_c(p) bind(c,name='vtkAxisActor2D_GetAdjustLabels') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_snaplabelstogrid_c(p,v) bind(c,name='vtkAxisActor2D_SetSnapLabelsToGrid')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_snaplabelstogrid_c(p) bind(c,name='vtkAxisActor2D_GetSnapLabelsToGrid') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_skipfirsttick_c(p,v) bind(c,name='vtkAxisActor2D_SetSkipFirstTick')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_skipfirsttick_c(p) bind(c,name='vtkAxisActor2D_GetSkipFirstTick') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_axisvisibility_c(p,v) bind(c,name='vtkAxisActor2D_SetAxisVisibility')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_axisvisibility_c(p) bind(c,name='vtkAxisActor2D_GetAxisVisibility') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_tickvisibility_c(p,v) bind(c,name='vtkAxisActor2D_SetTickVisibility')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_tickvisibility_c(p) bind(c,name='vtkAxisActor2D_GetTickVisibility') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_labelvisibility_c(p,v) bind(c,name='vtkAxisActor2D_SetLabelVisibility')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_labelvisibility_c(p) bind(c,name='vtkAxisActor2D_GetLabelVisibility') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_titlevisibility_c(p,v) bind(c,name='vtkAxisActor2D_SetTitleVisibility')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_titlevisibility_c(p) bind(c,name='vtkAxisActor2D_GetTitleVisibility') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_title_c(p,v) bind(c,name="vtkAxisActor2D_SetTitle")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(kind=c_char), intent(in) :: v(*)
        end subroutine
        integer(c_int) function get_title_c(p,v,cap) bind(c,name="vtkAxisActor2D_GetTitle")
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(kind=c_char), intent(out) :: v(*)
            integer(c_int), value :: cap
        end function
        subroutine set_labelformat_c(p,v) bind(c,name="vtkAxisActor2D_SetLabelFormat")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(kind=c_char), intent(in) :: v(*)
        end subroutine
        integer(c_int) function get_labelformat_c(p,v,cap) bind(c,name="vtkAxisActor2D_GetLabelFormat")
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(kind=c_char), intent(out) :: v(*)
            integer(c_int), value :: cap
        end function
        subroutine set_titletextproperty_c(p,q) bind(c,name="vtkAxisActor2D_SetTitleTextProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_titletextproperty_c(p) bind(c,name="vtkAxisActor2D_GetTitleTextProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_labeltextproperty_c(p,q) bind(c,name="vtkAxisActor2D_SetLabelTextProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_labeltextproperty_c(p) bind(c,name="vtkAxisActor2D_GetLabelTextProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_titleposition_c(p,v) bind(c,name='vtkAxisActor2D_SetTitlePosition')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_titleposition_c(p) bind(c,name='vtkAxisActor2D_GetTitlePosition') result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_fontfactor_c(p,v) bind(c,name='vtkAxisActor2D_SetFontFactor')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_fontfactor_c(p) bind(c,name='vtkAxisActor2D_GetFontFactor') result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_labelfactor_c(p,v) bind(c,name='vtkAxisActor2D_SetLabelFactor')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_labelfactor_c(p) bind(c,name='vtkAxisActor2D_GetLabelFactor') result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_sizefontrelativetoaxis_c(p,v) bind(c,name='vtkAxisActor2D_SetSizeFontRelativeToAxis')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_sizefontrelativetoaxis_c(p) bind(c,name='vtkAxisActor2D_GetSizeFontRelativeToAxis') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_usefontsizefromproperty_c(p,v) bind(c,name='vtkAxisActor2D_SetUseFontSizeFromProperty')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_usefontsizefromproperty_c(p) bind(c,name='vtkAxisActor2D_GetUseFontSizeFromProperty') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine get_adjustedrange_c(p,v) bind(c,name='vtkAxisActor2D_GetAdjustedRange')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        function get_adjustednumberoflabels_c(p) bind(c,name='vtkAxisActor2D_GetAdjustedNumberOfLabels') result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
    end interface
contains
    subroutine make(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine set_point1(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) &
            call set_point1_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_point1(this,v)
        class(vtkAxisActor2D), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_point1_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_point2(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) &
            call set_point2_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_point2(this,v)
        class(vtkAxisActor2D), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_point2_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_range(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) &
            call set_range_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_range(this,v)
        class(vtkAxisActor2D), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_range_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_rulerdistance(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_rulerdistance_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    function get_rulerdistance(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        real(rp) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = real(get_rulerdistance_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_numberoflabels(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_numberoflabels_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    function get_numberoflabels(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        integer(ip) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_numberoflabels_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_numberofminorticks(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_numberofminorticks_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    function get_numberofminorticks(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        integer(ip) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_numberofminorticks_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_ticklength(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_ticklength_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    function get_ticklength(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        integer(ip) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_ticklength_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_minorticklength(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_minorticklength_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    function get_minorticklength(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        integer(ip) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_minorticklength_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_tickoffset(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_tickoffset_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    function get_tickoffset(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        integer(ip) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_tickoffset_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_precision(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_precision_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    function get_precision(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        integer(ip) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_precision_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_notation(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_notation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    function get_notation(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        integer(ip) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_notation_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_rulermode(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_rulermode_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_rulermode(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_rulermode_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine rulermode_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetRulerMode(.true.)
    end subroutine

    subroutine rulermode_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetRulerMode(.false.)
    end subroutine

    subroutine set_adjustlabels(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_adjustlabels_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_adjustlabels(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_adjustlabels_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine adjustlabels_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetAdjustLabels(.true.)
    end subroutine

    subroutine adjustlabels_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetAdjustLabels(.false.)
    end subroutine

    subroutine set_snaplabelstogrid(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_snaplabelstogrid_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_snaplabelstogrid(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_snaplabelstogrid_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine snaplabelstogrid_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetSnapLabelsToGrid(.true.)
    end subroutine

    subroutine snaplabelstogrid_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetSnapLabelsToGrid(.false.)
    end subroutine

    subroutine set_skipfirsttick(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_skipfirsttick_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_skipfirsttick(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_skipfirsttick_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine skipfirsttick_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetSkipFirstTick(.true.)
    end subroutine

    subroutine skipfirsttick_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetSkipFirstTick(.false.)
    end subroutine

    subroutine set_axisvisibility(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_axisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_axisvisibility(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_axisvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine axisvisibility_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetAxisVisibility(.true.)
    end subroutine

    subroutine axisvisibility_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetAxisVisibility(.false.)
    end subroutine

    subroutine set_tickvisibility(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_tickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_tickvisibility(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_tickvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine tickvisibility_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetTickVisibility(.true.)
    end subroutine

    subroutine tickvisibility_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetTickVisibility(.false.)
    end subroutine

    subroutine set_labelvisibility(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_labelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_labelvisibility(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_labelvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine labelvisibility_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetLabelVisibility(.true.)
    end subroutine

    subroutine labelvisibility_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetLabelVisibility(.false.)
    end subroutine

    subroutine set_titlevisibility(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_titlevisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_titlevisibility(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_titlevisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine titlevisibility_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetTitleVisibility(.true.)
    end subroutine

    subroutine titlevisibility_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetTitleVisibility(.false.)
    end subroutine

    subroutine set_title(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        character(*), intent(in) :: v

        call set_title_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_title(this,v)
        class(vtkAxisActor2D), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(kind=c_char) :: probe(1)
        character(kind=c_char), allocatable :: buffer(:)
        integer(c_int) :: n, copied
        integer :: j

        n = get_title_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        v(:) = ' '
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_title_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1,min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_labelformat(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        character(*), intent(in) :: v

        call set_labelformat_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_labelformat(this,v)
        class(vtkAxisActor2D), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(kind=c_char) :: probe(1)
        character(kind=c_char), allocatable :: buffer(:)
        integer(c_int) :: n, copied
        integer :: j

        n = get_labelformat_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        v(:) = ' '
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_labelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1,min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_titletextproperty(this,property)
        class(vtkAxisActor2D), intent(inout) :: this
        type(vtkTextProperty), intent(in) :: property

        call set_titletextproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_titletextproperty(this,property)
        class(vtkAxisActor2D), intent(in) :: this
        type(vtkTextProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_titletextproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_labeltextproperty(this,property)
        class(vtkAxisActor2D), intent(inout) :: this
        type(vtkTextProperty), intent(in) :: property

        call set_labeltextproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_labeltextproperty(this,property)
        class(vtkAxisActor2D), intent(in) :: this
        type(vtkTextProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_labeltextproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_titleposition(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_titleposition_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    function get_titleposition(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        real(rp) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = real(get_titleposition_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_fontfactor(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_fontfactor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    function get_fontfactor(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        real(rp) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = real(get_fontfactor_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_labelfactor(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_labelfactor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    function get_labelfactor(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        real(rp) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = real(get_labelfactor_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_sizefontrelativetoaxis(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_sizefontrelativetoaxis_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_sizefontrelativetoaxis(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_sizefontrelativetoaxis_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine sizefontrelativetoaxis_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetSizeFontRelativeToAxis(.true.)
    end subroutine

    subroutine sizefontrelativetoaxis_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetSizeFontRelativeToAxis(.false.)
    end subroutine

    subroutine set_usefontsizefromproperty(this,v)
        class(vtkAxisActor2D), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_usefontsizefromproperty_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    function get_usefontsizefromproperty(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        logical :: v
        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_usefontsizefromproperty_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine usefontsizefromproperty_on(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetUseFontSizeFromProperty(.true.)
    end subroutine

    subroutine usefontsizefromproperty_off(this)
        class(vtkAxisActor2D), intent(inout) :: this
        call this%SetUseFontSizeFromProperty(.false.)
    end subroutine
    subroutine get_adjustedrange(this,v)
        class(vtkAxisActor2D), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_adjustedrange_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine
    function get_adjustednumberoflabels(this) result(v)
        class(vtkAxisActor2D), intent(in) :: this
        integer(ip) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_adjustednumberoflabels_c(this%GetInternalHandle()),ip)
    end function
end module
