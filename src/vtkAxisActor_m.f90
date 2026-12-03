module vtkAxisActor_m
    use iso_c_binding, only: c_ptr, c_associated, c_double, c_int, c_char, c_null_char
    use vtkActor_m, only: vtkActor
    use vtk_precision_m, only: rp, ip
    use vtkCamera_m, only: vtkCamera
    use vtkProperty_m, only: vtkProperty
    use vtkTextProperty_m, only: vtkTextProperty
    use vtkStringArray_m, only: vtkStringArray
    implicit none
    private
    public :: vtkAxisActor
    integer(ip), parameter, public :: VTK_AXIS_TYPE_X = 0_ip
    integer(ip), parameter, public :: VTK_AXIS_TYPE_Y = 1_ip
    integer(ip), parameter, public :: VTK_AXIS_TYPE_Z = 2_ip
    integer(ip), parameter, public :: VTK_AXIS_POS_MINMIN = 0_ip
    integer(ip), parameter, public :: VTK_AXIS_POS_MINMAX = 1_ip
    integer(ip), parameter, public :: VTK_AXIS_POS_MAXMAX = 2_ip
    integer(ip), parameter, public :: VTK_AXIS_POS_MAXMIN = 3_ip
    integer(ip), parameter, public :: VTK_TICKS_INSIDE = 0_ip
    integer(ip), parameter, public :: VTK_TICKS_OUTSIDE = 1_ip
    integer(ip), parameter, public :: VTK_TICKS_BOTH = 2_ip

    type, extends(vtkActor) :: vtkAxisActor
    contains
        procedure :: SetLabels => axis_set_labels
        procedure :: SetLabelScale => visual_setlabelscale
        procedure :: SetTitleScale => visual_settitlescale
        procedure :: New => make
        procedure :: SetCamera => set_camera
        procedure :: GetCamera => get_camera
        procedure :: SetBounds => set_bounds
        procedure :: GetBounds => get_bounds
        procedure :: SetPoint1 => set_point1
        procedure :: GetPoint1 => get_point1
        procedure :: SetPoint2 => set_point2
        procedure :: GetPoint2 => get_point2
        procedure :: SetRange => set_range
        procedure :: GetRange => get_range
        procedure :: SetMajorTickSize => set_majorticksize
        procedure :: GetMajorTickSize => get_majorticksize
        procedure :: SetMinorTickSize => set_minorticksize
        procedure :: GetMinorTickSize => get_minorticksize
        procedure :: SetMajorRangeStart => set_majorrangestart
        procedure :: GetMajorRangeStart => get_majorrangestart
        procedure :: SetMinorRangeStart => set_minorrangestart
        procedure :: GetMinorRangeStart => get_minorrangestart
        procedure :: SetDeltaRangeMajor => set_deltarangemajor
        procedure :: GetDeltaRangeMajor => get_deltarangemajor
        procedure :: SetDeltaRangeMinor => set_deltarangeminor
        procedure :: GetDeltaRangeMinor => get_deltarangeminor
        procedure :: SetMajorStart => set_majorstart
        procedure :: GetMajorStart => get_majorstart
        procedure :: SetDeltaMajor => set_deltamajor
        procedure :: GetDeltaMajor => get_deltamajor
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
        procedure :: SetExponentVisibility => set_exponentvisibility
        procedure :: GetExponentVisibility => get_exponentvisibility
        procedure :: ExponentVisibilityOn => exponentvisibility_on
        procedure :: ExponentVisibilityOff => exponentvisibility_off
        procedure :: SetMinorTicksVisible => set_minorticksvisible
        procedure :: GetMinorTicksVisible => get_minorticksvisible
        procedure :: MinorTicksVisibleOn => minorticksvisible_on
        procedure :: MinorTicksVisibleOff => minorticksvisible_off
        procedure :: SetDrawGridlines => set_drawgridlines
        procedure :: GetDrawGridlines => get_drawgridlines
        procedure :: DrawGridlinesOn => drawgridlines_on
        procedure :: DrawGridlinesOff => drawgridlines_off
        procedure :: SetDrawInnerGridlines => set_drawinnergridlines
        procedure :: GetDrawInnerGridlines => get_drawinnergridlines
        procedure :: DrawInnerGridlinesOn => drawinnergridlines_on
        procedure :: DrawInnerGridlinesOff => drawinnergridlines_off
        procedure :: SetDrawGridpolys => set_drawgridpolys
        procedure :: GetDrawGridpolys => get_drawgridpolys
        procedure :: DrawGridpolysOn => drawgridpolys_on
        procedure :: DrawGridpolysOff => drawgridpolys_off
        procedure :: SetDrawGridlinesOnly => set_drawgridlinesonly
        procedure :: GetDrawGridlinesOnly => get_drawgridlinesonly
        procedure :: DrawGridlinesOnlyOn => drawgridlinesonly_on
        procedure :: DrawGridlinesOnlyOff => drawgridlinesonly_off
        procedure :: SetLog => set_log
        procedure :: GetLog => get_log
        procedure :: LogOn => log_on
        procedure :: LogOff => log_off
        procedure :: SetAxisType => set_axistype
        procedure :: GetAxisType => get_axistype
        procedure :: SetAxisPosition => set_axisposition
        procedure :: GetAxisPosition => get_axisposition
        procedure :: SetTickLocation => set_ticklocation
        procedure :: GetTickLocation => get_ticklocation
        procedure :: SetDrawGridlinesLocation => set_drawgridlineslocation
        procedure :: GetDrawGridlinesLocation => get_drawgridlineslocation
        procedure :: SetGridlineXLength => set_gridlinexlength
        procedure :: GetGridlineXLength => get_gridlinexlength
        procedure :: SetGridlineYLength => set_gridlineylength
        procedure :: GetGridlineYLength => get_gridlineylength
        procedure :: SetGridlineZLength => set_gridlinezlength
        procedure :: GetGridlineZLength => get_gridlinezlength
        procedure :: SetTitle => set_title
        procedure :: GetTitle => get_title
        procedure :: SetLabelFormat => set_labelformat
        procedure :: GetLabelFormat => get_labelformat
        procedure :: SetTitleTextProperty => set_titletextproperty
        procedure :: GetTitleTextProperty => get_titletextproperty
        procedure :: SetLabelTextProperty => set_labeltextproperty
        procedure :: GetLabelTextProperty => get_labeltextproperty
        procedure :: SetAxisLinesProperty => set_axislinesproperty
        procedure :: GetAxisLinesProperty => get_axislinesproperty
        procedure :: SetAxisMainLineProperty => set_axismainlineproperty
        procedure :: GetAxisMainLineProperty => get_axismainlineproperty
        procedure :: SetAxisMajorTicksProperty => set_axismajorticksproperty
        procedure :: GetAxisMajorTicksProperty => get_axismajorticksproperty
        procedure :: SetAxisMinorTicksProperty => set_axisminorticksproperty
        procedure :: GetAxisMinorTicksProperty => get_axisminorticksproperty
        procedure :: SetGridlinesProperty => set_gridlinesproperty
        procedure :: GetGridlinesProperty => get_gridlinesproperty
        procedure :: SetInnerGridlinesProperty => set_innergridlinesproperty
        procedure :: GetInnerGridlinesProperty => get_innergridlinesproperty
        procedure :: SetGridpolysProperty => set_gridpolysproperty
        procedure :: GetGridpolysProperty => get_gridpolysproperty
        procedure :: SetAxisTypeToX => setaxistypetox
        procedure :: SetAxisTypeToY => setaxistypetoy
        procedure :: SetAxisTypeToZ => setaxistypetoz
        procedure :: SetAxisPositionToMinMin => setaxispositiontominmin
        procedure :: SetAxisPositionToMinMax => setaxispositiontominmax
        procedure :: SetAxisPositionToMaxMax => setaxispositiontomaxmax
        procedure :: SetAxisPositionToMaxMin => setaxispositiontomaxmin
        procedure :: SetTickLocationToInside => setticklocationtoinside
        procedure :: SetTickLocationToOutside => setticklocationtooutside
        procedure :: SetTickLocationToBoth => setticklocationtoboth
    end type

    interface
        function new_c() bind(c, name="vtkAxisActor_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine camera_c(p,c) bind(c, name="vtkAxisActor_SetCamera")
            import c_ptr
            type(c_ptr), value :: p,c
        end subroutine
        function get_camera_c(p) bind(c, name="vtkAxisActor_GetCamera") result(c)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: c
        end function
        subroutine bounds_c(p,b) bind(c, name="vtkAxisActor_SetBounds")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: b(6)
        end subroutine
        subroutine get_bounds_c(p,b) bind(c, name="vtkAxisActor_GetBounds")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: b(6)
        end subroutine
        subroutine set_point1_c(p,v) bind(c, name="vtkAxisActor_SetPoint1")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_point1_c(p,v) bind(c, name="vtkAxisActor_GetPoint1")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_point2_c(p,v) bind(c, name="vtkAxisActor_SetPoint2")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_point2_c(p,v) bind(c, name="vtkAxisActor_GetPoint2")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_range_c(p,v) bind(c, name="vtkAxisActor_SetRange")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_range_c(p,v) bind(c, name="vtkAxisActor_GetRange")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine set_majorticksize_c(p,v) bind(c, name="vtkAxisActor_SetMajorTickSize")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in), value :: v
        end subroutine
        subroutine get_majorticksize_c(p,v) bind(c, name="vtkAxisActor_GetMajorTickSize")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_minorticksize_c(p,v) bind(c, name="vtkAxisActor_SetMinorTickSize")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in), value :: v
        end subroutine
        subroutine get_minorticksize_c(p,v) bind(c, name="vtkAxisActor_GetMinorTickSize")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_majorrangestart_c(p,v) bind(c, name="vtkAxisActor_SetMajorRangeStart")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in), value :: v
        end subroutine
        subroutine get_majorrangestart_c(p,v) bind(c, name="vtkAxisActor_GetMajorRangeStart")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_minorrangestart_c(p,v) bind(c, name="vtkAxisActor_SetMinorRangeStart")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in), value :: v
        end subroutine
        subroutine get_minorrangestart_c(p,v) bind(c, name="vtkAxisActor_GetMinorRangeStart")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_deltarangemajor_c(p,v) bind(c, name="vtkAxisActor_SetDeltaRangeMajor")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in), value :: v
        end subroutine
        subroutine get_deltarangemajor_c(p,v) bind(c, name="vtkAxisActor_GetDeltaRangeMajor")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_deltarangeminor_c(p,v) bind(c, name="vtkAxisActor_SetDeltaRangeMinor")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(in), value :: v
        end subroutine
        subroutine get_deltarangeminor_c(p,v) bind(c, name="vtkAxisActor_GetDeltaRangeMinor")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_majorstart_c(p,a,v) bind(c, name="vtkAxisActor_SetMajorStart")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: a
            real(c_double), intent(in), value :: v
        end subroutine
        subroutine get_majorstart_c(p,a,v) bind(c, name="vtkAxisActor_GetMajorStart")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: a
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_deltamajor_c(p,a,v) bind(c, name="vtkAxisActor_SetDeltaMajor")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: a
            real(c_double), intent(in), value :: v
        end subroutine
        subroutine get_deltamajor_c(p,a,v) bind(c, name="vtkAxisActor_GetDeltaMajor")
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: a
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_axisvisibility_c(p,v) bind(c, name="vtkAxisActor_SetAxisVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_axisvisibility_c(p,v) bind(c, name="vtkAxisActor_GetAxisVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_tickvisibility_c(p,v) bind(c, name="vtkAxisActor_SetTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_tickvisibility_c(p,v) bind(c, name="vtkAxisActor_GetTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_labelvisibility_c(p,v) bind(c, name="vtkAxisActor_SetLabelVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_labelvisibility_c(p,v) bind(c, name="vtkAxisActor_GetLabelVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_titlevisibility_c(p,v) bind(c, name="vtkAxisActor_SetTitleVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_titlevisibility_c(p,v) bind(c, name="vtkAxisActor_GetTitleVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_exponentvisibility_c(p,v) bind(c, name="vtkAxisActor_SetExponentVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_exponentvisibility_c(p,v) bind(c, name="vtkAxisActor_GetExponentVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_minorticksvisible_c(p,v) bind(c, name="vtkAxisActor_SetMinorTicksVisible")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_minorticksvisible_c(p,v) bind(c, name="vtkAxisActor_GetMinorTicksVisible")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_drawgridlines_c(p,v) bind(c, name="vtkAxisActor_SetDrawGridlines")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_drawgridlines_c(p,v) bind(c, name="vtkAxisActor_GetDrawGridlines")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_drawinnergridlines_c(p,v) bind(c, name="vtkAxisActor_SetDrawInnerGridlines")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_drawinnergridlines_c(p,v) bind(c, name="vtkAxisActor_GetDrawInnerGridlines")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_drawgridpolys_c(p,v) bind(c, name="vtkAxisActor_SetDrawGridpolys")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_drawgridpolys_c(p,v) bind(c, name="vtkAxisActor_GetDrawGridpolys")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_drawgridlinesonly_c(p,v) bind(c, name="vtkAxisActor_SetDrawGridlinesOnly")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_drawgridlinesonly_c(p,v) bind(c, name="vtkAxisActor_GetDrawGridlinesOnly")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_log_c(p,v) bind(c, name="vtkAxisActor_SetLog")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_log_c(p,v) bind(c, name="vtkAxisActor_GetLog")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_axistype_c(p,v) bind(c, name="vtkAxisActor_SetAxisType")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_axistype_c(p,v) bind(c, name="vtkAxisActor_GetAxisType")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_axisposition_c(p,v) bind(c, name="vtkAxisActor_SetAxisPosition")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_axisposition_c(p,v) bind(c, name="vtkAxisActor_GetAxisPosition")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_ticklocation_c(p,v) bind(c, name="vtkAxisActor_SetTickLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_ticklocation_c(p,v) bind(c, name="vtkAxisActor_GetTickLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_drawgridlineslocation_c(p,v) bind(c, name="vtkAxisActor_SetDrawGridlinesLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_drawgridlineslocation_c(p,v) bind(c, name="vtkAxisActor_GetDrawGridlinesLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_gridlinexlength_c(p,v) bind(c, name="vtkAxisActor_SetGridlineXLength")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_gridlinexlength_c(p,v) bind(c, name="vtkAxisActor_GetGridlineXLength")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_gridlineylength_c(p,v) bind(c, name="vtkAxisActor_SetGridlineYLength")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_gridlineylength_c(p,v) bind(c, name="vtkAxisActor_GetGridlineYLength")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_gridlinezlength_c(p,v) bind(c, name="vtkAxisActor_SetGridlineZLength")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_gridlinezlength_c(p,v) bind(c, name="vtkAxisActor_GetGridlineZLength")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_title_c(p,v) bind(c,name="vtkAxisActor_SetTitle")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(kind=c_char), intent(in) :: v(*)
        end subroutine
        integer(c_int) function get_title_c(p,v,cap) bind(c,name="vtkAxisActor_GetTitle")
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(kind=c_char), intent(out) :: v(*)
            integer(c_int), value :: cap
        end function
        subroutine set_labelformat_c(p,v) bind(c,name="vtkAxisActor_SetLabelFormat")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(kind=c_char), intent(in) :: v(*)
        end subroutine
        integer(c_int) function get_labelformat_c(p,v,cap) bind(c,name="vtkAxisActor_GetLabelFormat")
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(kind=c_char), intent(out) :: v(*)
            integer(c_int), value :: cap
        end function
        subroutine set_titletextproperty_c(p,q) bind(c,name="vtkAxisActor_SetTitleTextProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_titletextproperty_c(p) bind(c,name="vtkAxisActor_GetTitleTextProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_labeltextproperty_c(p,q) bind(c,name="vtkAxisActor_SetLabelTextProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_labeltextproperty_c(p) bind(c,name="vtkAxisActor_GetLabelTextProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_axislinesproperty_c(p,q) bind(c,name="vtkAxisActor_SetAxisLinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_axislinesproperty_c(p) bind(c,name="vtkAxisActor_GetAxisLinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_axismainlineproperty_c(p,q) bind(c,name="vtkAxisActor_SetAxisMainLineProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_axismainlineproperty_c(p) bind(c,name="vtkAxisActor_GetAxisMainLineProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_axismajorticksproperty_c(p,q) bind(c,name="vtkAxisActor_SetAxisMajorTicksProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_axismajorticksproperty_c(p) bind(c,name="vtkAxisActor_GetAxisMajorTicksProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_axisminorticksproperty_c(p,q) bind(c,name="vtkAxisActor_SetAxisMinorTicksProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_axisminorticksproperty_c(p) bind(c,name="vtkAxisActor_GetAxisMinorTicksProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_gridlinesproperty_c(p,q) bind(c,name="vtkAxisActor_SetGridlinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_gridlinesproperty_c(p) bind(c,name="vtkAxisActor_GetGridlinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_innergridlinesproperty_c(p,q) bind(c,name="vtkAxisActor_SetInnerGridlinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_innergridlinesproperty_c(p) bind(c,name="vtkAxisActor_GetInnerGridlinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_gridpolysproperty_c(p,q) bind(c,name="vtkAxisActor_SetGridpolysProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_gridpolysproperty_c(p) bind(c,name="vtkAxisActor_GetGridpolysProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine visual_settitlescale_c(p,v) bind(c, name="vtkAxisActor_SetTitleScale")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine visual_setlabelscale_c(p,v) bind(c, name="vtkAxisActor_SetLabelScale")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine axis_set_labels_c(p,q) bind(c, name="vtkAxisActor_SetLabels")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
    end interface
contains
    subroutine make(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine set_camera(this,camera)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkCamera), intent(in) :: camera
        if (c_associated(this%GetInternalHandle())) &
            call camera_c(this%GetInternalHandle(),camera%GetInternalHandle())
    end subroutine

    subroutine get_camera(this,camera)
        class(vtkAxisActor), intent(in) :: this
        type(vtkCamera), intent(inout) :: camera
        call camera%Delete()
        if (c_associated(this%GetInternalHandle())) &
            call camera%AdoptInternalHandle(get_camera_c(this%GetInternalHandle()))
    end subroutine

    subroutine set_bounds(this,bounds)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: bounds(6)
        if (c_associated(this%GetInternalHandle())) &
            call bounds_c(this%GetInternalHandle(),real(bounds,c_double))
    end subroutine

    subroutine get_bounds(this,bounds)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: bounds(6)
        real(c_double) :: b(6)
        b = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) call get_bounds_c(this%GetInternalHandle(),b)
        bounds = real(b,rp)
    end subroutine
    subroutine set_point1(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        if (c_associated(this%GetInternalHandle())) &
            call set_point1_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_point1(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_point1_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_point2(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        if (c_associated(this%GetInternalHandle())) &
            call set_point2_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_point2(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_point2_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_range(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) &
            call set_range_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_range(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_range_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_majorticksize(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_majorticksize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_majorticksize(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_majorticksize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_minorticksize(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_minorticksize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_minorticksize(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_minorticksize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_majorrangestart(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_majorrangestart_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_majorrangestart(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_majorrangestart_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_minorrangestart(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_minorrangestart_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_minorrangestart(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_minorrangestart_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_deltarangemajor(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_deltarangemajor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_deltarangemajor(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_deltarangemajor_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_deltarangeminor(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_deltarangeminor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_deltarangeminor(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_deltarangeminor_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_majorstart(this,a,v)
        class(vtkAxisActor), intent(inout) :: this
        integer(ip), intent(in) :: a
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle()) .and. a>=0_ip .and. a<=2_ip) &
            call set_majorstart_c(this%GetInternalHandle(),int(a,c_int),real(v,c_double))
    end subroutine

    subroutine get_majorstart(this,a,v)
        class(vtkAxisActor), intent(in) :: this
        integer(ip), intent(in) :: a
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle()) .and. a>=0_ip .and. a<=2_ip) &
            call get_majorstart_c(this%GetInternalHandle(),int(a,c_int),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_deltamajor(this,a,v)
        class(vtkAxisActor), intent(inout) :: this
        integer(ip), intent(in) :: a
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle()) .and. a>=0_ip .and. a<=2_ip) &
            call set_deltamajor_c(this%GetInternalHandle(),int(a,c_int),real(v,c_double))
    end subroutine

    subroutine get_deltamajor(this,a,v)
        class(vtkAxisActor), intent(in) :: this
        integer(ip), intent(in) :: a
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle()) .and. a>=0_ip .and. a<=2_ip) &
            call get_deltamajor_c(this%GetInternalHandle(),int(a,c_int),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_axisvisibility(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_axisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_axisvisibility(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_axisvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine axisvisibility_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisVisibility(.true.)
    end subroutine

    subroutine axisvisibility_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisVisibility(.false.)
    end subroutine

    subroutine set_tickvisibility(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_tickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_tickvisibility(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_tickvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine tickvisibility_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetTickVisibility(.true.)
    end subroutine

    subroutine tickvisibility_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetTickVisibility(.false.)
    end subroutine

    subroutine set_labelvisibility(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_labelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_labelvisibility(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_labelvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine labelvisibility_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetLabelVisibility(.true.)
    end subroutine

    subroutine labelvisibility_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetLabelVisibility(.false.)
    end subroutine

    subroutine set_titlevisibility(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_titlevisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_titlevisibility(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_titlevisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine titlevisibility_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetTitleVisibility(.true.)
    end subroutine

    subroutine titlevisibility_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetTitleVisibility(.false.)
    end subroutine

    subroutine set_exponentvisibility(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_exponentvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_exponentvisibility(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_exponentvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine exponentvisibility_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetExponentVisibility(.true.)
    end subroutine

    subroutine exponentvisibility_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetExponentVisibility(.false.)
    end subroutine

    subroutine set_minorticksvisible(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_minorticksvisible_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_minorticksvisible(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_minorticksvisible_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine minorticksvisible_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetMinorTicksVisible(.true.)
    end subroutine

    subroutine minorticksvisible_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetMinorTicksVisible(.false.)
    end subroutine

    subroutine set_drawgridlines(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_drawgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_drawgridlines(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_drawgridlines_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine drawgridlines_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetDrawGridlines(.true.)
    end subroutine

    subroutine drawgridlines_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetDrawGridlines(.false.)
    end subroutine

    subroutine set_drawinnergridlines(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_drawinnergridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_drawinnergridlines(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_drawinnergridlines_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine drawinnergridlines_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetDrawInnerGridlines(.true.)
    end subroutine

    subroutine drawinnergridlines_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetDrawInnerGridlines(.false.)
    end subroutine

    subroutine set_drawgridpolys(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_drawgridpolys_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_drawgridpolys(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_drawgridpolys_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine drawgridpolys_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetDrawGridpolys(.true.)
    end subroutine

    subroutine drawgridpolys_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetDrawGridpolys(.false.)
    end subroutine

    subroutine set_drawgridlinesonly(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_drawgridlinesonly_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_drawgridlinesonly(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_drawgridlinesonly_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine drawgridlinesonly_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetDrawGridlinesOnly(.true.)
    end subroutine

    subroutine drawgridlinesonly_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetDrawGridlinesOnly(.false.)
    end subroutine

    subroutine set_log(this,v)
        class(vtkAxisActor), intent(inout) :: this
        logical, intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_log_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_log(this,v)
        class(vtkAxisActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_log_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine log_on(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetLog(.true.)
    end subroutine

    subroutine log_off(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetLog(.false.)
    end subroutine

    subroutine set_axistype(this,v)
        class(vtkAxisActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_axistype_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    subroutine get_axistype(this,v)
        class(vtkAxisActor), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_axistype_c(this%GetInternalHandle(),tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine set_axisposition(this,v)
        class(vtkAxisActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_axisposition_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    subroutine get_axisposition(this,v)
        class(vtkAxisActor), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_axisposition_c(this%GetInternalHandle(),tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine set_ticklocation(this,v)
        class(vtkAxisActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_ticklocation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    subroutine get_ticklocation(this,v)
        class(vtkAxisActor), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_ticklocation_c(this%GetInternalHandle(),tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine set_drawgridlineslocation(this,v)
        class(vtkAxisActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_drawgridlineslocation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    subroutine get_drawgridlineslocation(this,v)
        class(vtkAxisActor), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_drawgridlineslocation_c(this%GetInternalHandle(),tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine set_gridlinexlength(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_gridlinexlength_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_gridlinexlength(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_gridlinexlength_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_gridlineylength(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_gridlineylength_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_gridlineylength(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_gridlineylength_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_gridlinezlength(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_gridlinezlength_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_gridlinezlength(this,v)
        class(vtkAxisActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_gridlinezlength_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_title(this,v)
        class(vtkAxisActor), intent(inout) :: this
        character(*), intent(in) :: v

        call set_title_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_title(this,v)
        class(vtkAxisActor), intent(in) :: this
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
        class(vtkAxisActor), intent(inout) :: this
        character(*), intent(in) :: v

        call set_labelformat_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_labelformat(this,v)
        class(vtkAxisActor), intent(in) :: this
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
        class(vtkAxisActor), intent(inout) :: this
        type(vtkTextProperty), intent(in) :: property

        call set_titletextproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_titletextproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkTextProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_titletextproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_labeltextproperty(this,property)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkTextProperty), intent(in) :: property

        call set_labeltextproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_labeltextproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkTextProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_labeltextproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_axislinesproperty(this,property)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_axislinesproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_axislinesproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_axislinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_axismainlineproperty(this,property)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_axismainlineproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_axismainlineproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_axismainlineproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_axismajorticksproperty(this,property)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_axismajorticksproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_axismajorticksproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_axismajorticksproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_axisminorticksproperty(this,property)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_axisminorticksproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_axisminorticksproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_axisminorticksproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_gridlinesproperty(this,property)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_gridlinesproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_gridlinesproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_gridlinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_innergridlinesproperty(this,property)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_innergridlinesproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_innergridlinesproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_innergridlinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_gridpolysproperty(this,property)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_gridpolysproperty_c(this%GetInternalHandle(),property%GetInternalHandle())
    end subroutine

    subroutine get_gridpolysproperty(this,property)
        class(vtkAxisActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_gridpolysproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine setaxistypetox(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisType(VTK_AXIS_TYPE_X)
    end subroutine

    subroutine setaxistypetoy(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisType(VTK_AXIS_TYPE_Y)
    end subroutine

    subroutine setaxistypetoz(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisType(VTK_AXIS_TYPE_Z)
    end subroutine

    subroutine setaxispositiontominmin(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisPosition(VTK_AXIS_POS_MINMIN)
    end subroutine

    subroutine setaxispositiontominmax(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisPosition(VTK_AXIS_POS_MINMAX)
    end subroutine

    subroutine setaxispositiontomaxmax(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisPosition(VTK_AXIS_POS_MAXMAX)
    end subroutine

    subroutine setaxispositiontomaxmin(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetAxisPosition(VTK_AXIS_POS_MAXMIN)
    end subroutine

    subroutine setticklocationtoinside(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetTickLocation(VTK_TICKS_INSIDE)
    end subroutine

    subroutine setticklocationtooutside(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetTickLocation(VTK_TICKS_OUTSIDE)
    end subroutine

    subroutine setticklocationtoboth(this)
        class(vtkAxisActor), intent(inout) :: this
        call this%SetTickLocation(VTK_TICKS_BOTH)
    end subroutine

    subroutine visual_settitlescale(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_settitlescale_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine
    subroutine visual_setlabelscale(this,v)
        class(vtkAxisActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_setlabelscale_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine
    subroutine axis_set_labels(this,labels)
        class(vtkAxisActor), intent(inout) :: this
        type(vtkStringArray), intent(in) :: labels
        if (c_associated(this%GetInternalHandle()) .and. c_associated(labels%GetInternalHandle())) &
            call axis_set_labels_c(this%GetInternalHandle(),labels%GetInternalHandle())
    end subroutine

end module
