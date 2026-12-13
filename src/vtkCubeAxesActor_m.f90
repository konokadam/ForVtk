module vtkCubeAxesActor_m
    use iso_c_binding, only: c_ptr, c_associated, c_double, c_char, c_null_char, c_int
    use vtkActor_m, only: vtkActor
    use vtk_precision_m, only: rp, ip
    use iso_c_binding, only: c_null_ptr
    use vtkStringArray_m, only: vtkStringArray
    use vtkCamera_m, only: vtkCamera
    use vtkTextProperty_m, only: vtkTextProperty
    use vtkProperty_m, only: vtkProperty
    implicit none
    private
    public :: vtkCubeAxesActor

    integer(ip), parameter, public :: VTK_FLY_OUTER_EDGES = 0_ip
    integer(ip), parameter, public :: VTK_FLY_CLOSEST_TRIAD = 1_ip
    integer(ip), parameter, public :: VTK_FLY_FURTHEST_TRIAD = 2_ip
    integer(ip), parameter, public :: VTK_FLY_STATIC_TRIAD = 3_ip
    integer(ip), parameter, public :: VTK_FLY_STATIC_EDGES = 4_ip
    integer(ip), parameter, public :: VTK_TICKS_INSIDE = 0_ip
    integer(ip), parameter, public :: VTK_TICKS_OUTSIDE = 1_ip
    integer(ip), parameter, public :: VTK_TICKS_BOTH = 2_ip
    integer(ip), parameter, public :: VTK_GRID_LINES_ALL = 0_ip
    integer(ip), parameter, public :: VTK_GRID_LINES_CLOSEST = 1_ip
    integer(ip), parameter, public :: VTK_GRID_LINES_FURTHEST = 2_ip

    type, extends(vtkActor) :: vtkCubeAxesActor
    contains
        procedure :: SetLabelOffset => visual_setlabeloffset
        procedure :: GetLabelOffset => visual_getlabeloffset
        procedure :: SetScreenSize => visual_setscreensize
        procedure :: New => make
        procedure :: SetAxisLabels => set_axis_labels
        procedure :: GetAxisLabels => get_axis_labels
        procedure :: SetCamera => set_camera
        procedure :: GetCamera => get_camera
        procedure :: SetBounds => set_bounds
        procedure :: GetBounds => get_bounds
        procedure :: SetXAxisRange => set_xaxisrange
        procedure :: GetXAxisRange => get_xaxisrange
        procedure :: SetXTitle => set_xtitle
        procedure :: GetXTitle => get_xtitle
        procedure :: SetXUnits => set_xunits
        procedure :: GetXUnits => get_xunits
        procedure :: SetXLabelFormat => set_xlabelformat
        procedure :: GetXLabelFormat => get_xlabelformat
        procedure :: SetYAxisRange => set_yaxisrange
        procedure :: GetYAxisRange => get_yaxisrange
        procedure :: SetYTitle => set_ytitle
        procedure :: GetYTitle => get_ytitle
        procedure :: SetYUnits => set_yunits
        procedure :: GetYUnits => get_yunits
        procedure :: SetYLabelFormat => set_ylabelformat
        procedure :: GetYLabelFormat => get_ylabelformat
        procedure :: SetZAxisRange => set_zaxisrange
        procedure :: GetZAxisRange => get_zaxisrange
        procedure :: SetZTitle => set_ztitle
        procedure :: GetZTitle => get_ztitle
        procedure :: SetZUnits => set_zunits
        procedure :: GetZUnits => get_zunits
        procedure :: SetZLabelFormat => set_zlabelformat
        procedure :: GetZLabelFormat => get_zlabelformat
        procedure :: SetXAxisVisibility => set_xaxisvisibility
        procedure :: GetXAxisVisibility => get_xaxisvisibility
        procedure :: XAxisVisibilityOn => on_xaxisvisibility
        procedure :: XAxisVisibilityOff => off_xaxisvisibility
        procedure :: SetXAxisLabelVisibility => set_xaxislabelvisibility
        procedure :: GetXAxisLabelVisibility => get_xaxislabelvisibility
        procedure :: XAxisLabelVisibilityOn => on_xaxislabelvisibility
        procedure :: XAxisLabelVisibilityOff => off_xaxislabelvisibility
        procedure :: SetXAxisTickVisibility => set_xaxistickvisibility
        procedure :: GetXAxisTickVisibility => get_xaxistickvisibility
        procedure :: XAxisTickVisibilityOn => on_xaxistickvisibility
        procedure :: XAxisTickVisibilityOff => off_xaxistickvisibility
        procedure :: SetXAxisMinorTickVisibility => set_xaxisminortickvisibility
        procedure :: GetXAxisMinorTickVisibility => get_xaxisminortickvisibility
        procedure :: XAxisMinorTickVisibilityOn => on_xaxisminortickvisibility
        procedure :: XAxisMinorTickVisibilityOff => off_xaxisminortickvisibility
        procedure :: SetDrawXGridlines => set_drawxgridlines
        procedure :: GetDrawXGridlines => get_drawxgridlines
        procedure :: DrawXGridlinesOn => on_drawxgridlines
        procedure :: DrawXGridlinesOff => off_drawxgridlines
        procedure :: SetDrawXInnerGridlines => set_drawxinnergridlines
        procedure :: GetDrawXInnerGridlines => get_drawxinnergridlines
        procedure :: DrawXInnerGridlinesOn => on_drawxinnergridlines
        procedure :: DrawXInnerGridlinesOff => off_drawxinnergridlines
        procedure :: SetDrawXGridpolys => set_drawxgridpolys
        procedure :: GetDrawXGridpolys => get_drawxgridpolys
        procedure :: DrawXGridpolysOn => on_drawxgridpolys
        procedure :: DrawXGridpolysOff => off_drawxgridpolys
        procedure :: SetYAxisVisibility => set_yaxisvisibility
        procedure :: GetYAxisVisibility => get_yaxisvisibility
        procedure :: YAxisVisibilityOn => on_yaxisvisibility
        procedure :: YAxisVisibilityOff => off_yaxisvisibility
        procedure :: SetYAxisLabelVisibility => set_yaxislabelvisibility
        procedure :: GetYAxisLabelVisibility => get_yaxislabelvisibility
        procedure :: YAxisLabelVisibilityOn => on_yaxislabelvisibility
        procedure :: YAxisLabelVisibilityOff => off_yaxislabelvisibility
        procedure :: SetYAxisTickVisibility => set_yaxistickvisibility
        procedure :: GetYAxisTickVisibility => get_yaxistickvisibility
        procedure :: YAxisTickVisibilityOn => on_yaxistickvisibility
        procedure :: YAxisTickVisibilityOff => off_yaxistickvisibility
        procedure :: SetYAxisMinorTickVisibility => set_yaxisminortickvisibility
        procedure :: GetYAxisMinorTickVisibility => get_yaxisminortickvisibility
        procedure :: YAxisMinorTickVisibilityOn => on_yaxisminortickvisibility
        procedure :: YAxisMinorTickVisibilityOff => off_yaxisminortickvisibility
        procedure :: SetDrawYGridlines => set_drawygridlines
        procedure :: GetDrawYGridlines => get_drawygridlines
        procedure :: DrawYGridlinesOn => on_drawygridlines
        procedure :: DrawYGridlinesOff => off_drawygridlines
        procedure :: SetDrawYInnerGridlines => set_drawyinnergridlines
        procedure :: GetDrawYInnerGridlines => get_drawyinnergridlines
        procedure :: DrawYInnerGridlinesOn => on_drawyinnergridlines
        procedure :: DrawYInnerGridlinesOff => off_drawyinnergridlines
        procedure :: SetDrawYGridpolys => set_drawygridpolys
        procedure :: GetDrawYGridpolys => get_drawygridpolys
        procedure :: DrawYGridpolysOn => on_drawygridpolys
        procedure :: DrawYGridpolysOff => off_drawygridpolys
        procedure :: SetZAxisVisibility => set_zaxisvisibility
        procedure :: GetZAxisVisibility => get_zaxisvisibility
        procedure :: ZAxisVisibilityOn => on_zaxisvisibility
        procedure :: ZAxisVisibilityOff => off_zaxisvisibility
        procedure :: SetZAxisLabelVisibility => set_zaxislabelvisibility
        procedure :: GetZAxisLabelVisibility => get_zaxislabelvisibility
        procedure :: ZAxisLabelVisibilityOn => on_zaxislabelvisibility
        procedure :: ZAxisLabelVisibilityOff => off_zaxislabelvisibility
        procedure :: SetZAxisTickVisibility => set_zaxistickvisibility
        procedure :: GetZAxisTickVisibility => get_zaxistickvisibility
        procedure :: ZAxisTickVisibilityOn => on_zaxistickvisibility
        procedure :: ZAxisTickVisibilityOff => off_zaxistickvisibility
        procedure :: SetZAxisMinorTickVisibility => set_zaxisminortickvisibility
        procedure :: GetZAxisMinorTickVisibility => get_zaxisminortickvisibility
        procedure :: ZAxisMinorTickVisibilityOn => on_zaxisminortickvisibility
        procedure :: ZAxisMinorTickVisibilityOff => off_zaxisminortickvisibility
        procedure :: SetDrawZGridlines => set_drawzgridlines
        procedure :: GetDrawZGridlines => get_drawzgridlines
        procedure :: DrawZGridlinesOn => on_drawzgridlines
        procedure :: DrawZGridlinesOff => off_drawzgridlines
        procedure :: SetDrawZInnerGridlines => set_drawzinnergridlines
        procedure :: GetDrawZInnerGridlines => get_drawzinnergridlines
        procedure :: DrawZInnerGridlinesOn => on_drawzinnergridlines
        procedure :: DrawZInnerGridlinesOff => off_drawzinnergridlines
        procedure :: SetDrawZGridpolys => set_drawzgridpolys
        procedure :: GetDrawZGridpolys => get_drawzgridpolys
        procedure :: DrawZGridpolysOn => on_drawzgridpolys
        procedure :: DrawZGridpolysOff => off_drawzgridpolys
        procedure :: SetFlyMode => set_flymode
        procedure :: GetFlyMode => get_flymode
        procedure :: SetFlyModeToOuterEdges => setflymodetoouteredges
        procedure :: SetFlyModeToClosestTriad => setflymodetoclosesttriad
        procedure :: SetFlyModeToFurthestTriad => setflymodetofurthesttriad
        procedure :: SetFlyModeToStaticTriad => setflymodetostatictriad
        procedure :: SetFlyModeToStaticEdges => setflymodetostaticedges
        procedure :: SetTickLocation => set_ticklocation
        procedure :: GetTickLocation => get_ticklocation
        procedure :: SetTickLocationToInside => setticklocationtoinside
        procedure :: SetTickLocationToOutside => setticklocationtooutside
        procedure :: SetTickLocationToBoth => setticklocationtoboth
        procedure :: SetGridLineLocation => set_gridlinelocation
        procedure :: GetGridLineLocation => get_gridlinelocation
        procedure :: GetTitleTextProperty => gettitletextproperty
        procedure :: GetLabelTextProperty => getlabeltextproperty
        procedure :: GetXAxesLinesProperty => get_xaxeslinesproperty
        procedure :: SetXAxesLinesProperty => set_xaxeslinesproperty
        procedure :: GetXAxesGridlinesProperty => get_xaxesgridlinesproperty
        procedure :: SetXAxesGridlinesProperty => set_xaxesgridlinesproperty
        procedure :: GetXAxesInnerGridlinesProperty => get_xaxesinnergridlinesproperty
        procedure :: SetXAxesInnerGridlinesProperty => set_xaxesinnergridlinesproperty
        procedure :: GetXAxesGridpolysProperty => get_xaxesgridpolysproperty
        procedure :: SetXAxesGridpolysProperty => set_xaxesgridpolysproperty
        procedure :: GetYAxesLinesProperty => get_yaxeslinesproperty
        procedure :: SetYAxesLinesProperty => set_yaxeslinesproperty
        procedure :: GetYAxesGridlinesProperty => get_yaxesgridlinesproperty
        procedure :: SetYAxesGridlinesProperty => set_yaxesgridlinesproperty
        procedure :: GetYAxesInnerGridlinesProperty => get_yaxesinnergridlinesproperty
        procedure :: SetYAxesInnerGridlinesProperty => set_yaxesinnergridlinesproperty
        procedure :: GetYAxesGridpolysProperty => get_yaxesgridpolysproperty
        procedure :: SetYAxesGridpolysProperty => set_yaxesgridpolysproperty
        procedure :: GetZAxesLinesProperty => get_zaxeslinesproperty
        procedure :: SetZAxesLinesProperty => set_zaxeslinesproperty
        procedure :: GetZAxesGridlinesProperty => get_zaxesgridlinesproperty
        procedure :: SetZAxesGridlinesProperty => set_zaxesgridlinesproperty
        procedure :: GetZAxesInnerGridlinesProperty => get_zaxesinnergridlinesproperty
        procedure :: SetZAxesInnerGridlinesProperty => set_zaxesinnergridlinesproperty
        procedure :: GetZAxesGridpolysProperty => get_zaxesgridpolysproperty
        procedure :: SetZAxesGridpolysProperty => set_zaxesgridpolysproperty
    end type

    interface
        subroutine set_axis_labels_c(p, axis, labels) bind(C, name="vtkCubeAxesActor_SetAxisLabels")
            import :: c_ptr, c_int
            type(c_ptr), value :: p, labels
            integer(c_int), value :: axis
        end subroutine

        function get_axis_labels_c(p, axis) bind(C, name="vtkCubeAxesActor_GetAxisLabels") result(labels)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: axis
            type(c_ptr) :: labels
        end function
        function new_c() bind(c, name="vtkCubeAxesActor_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine camera_c(p,c) bind(c, name="vtkCubeAxesActor_SetCamera")
            import c_ptr
            type(c_ptr), value :: p,c
        end subroutine
        function get_camera_c(p) bind(c, name="vtkCubeAxesActor_GetCamera") result(c)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: c
        end function
        subroutine bounds_c(p,b) bind(c, name="vtkCubeAxesActor_SetBounds")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: b(6)
        end subroutine
        subroutine get_bounds_c(p,b) bind(c, name="vtkCubeAxesActor_GetBounds")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: b(6)
        end subroutine
        subroutine set_xaxisrange_c(p,v) bind(c, name="vtkCubeAxesActor_SetXAxisRange")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_xaxisrange_c(p,v) bind(c, name="vtkCubeAxesActor_GetXAxisRange")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine set_xtitle_c(p,v) bind(c, name="vtkCubeAxesActor_SetXTitle")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_xtitle_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetXTitle") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_xunits_c(p,v) bind(c, name="vtkCubeAxesActor_SetXUnits")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_xunits_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetXUnits") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_xlabelformat_c(p,v) bind(c, name="vtkCubeAxesActor_SetXLabelFormat")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_xlabelformat_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetXLabelFormat") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_yaxisrange_c(p,v) bind(c, name="vtkCubeAxesActor_SetYAxisRange")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_yaxisrange_c(p,v) bind(c, name="vtkCubeAxesActor_GetYAxisRange")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine set_ytitle_c(p,v) bind(c, name="vtkCubeAxesActor_SetYTitle")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_ytitle_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetYTitle") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_yunits_c(p,v) bind(c, name="vtkCubeAxesActor_SetYUnits")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_yunits_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetYUnits") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_ylabelformat_c(p,v) bind(c, name="vtkCubeAxesActor_SetYLabelFormat")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_ylabelformat_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetYLabelFormat") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_zaxisrange_c(p,v) bind(c, name="vtkCubeAxesActor_SetZAxisRange")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_zaxisrange_c(p,v) bind(c, name="vtkCubeAxesActor_GetZAxisRange")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine set_ztitle_c(p,v) bind(c, name="vtkCubeAxesActor_SetZTitle")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_ztitle_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetZTitle") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_zunits_c(p,v) bind(c, name="vtkCubeAxesActor_SetZUnits")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_zunits_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetZUnits") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_zlabelformat_c(p,v) bind(c, name="vtkCubeAxesActor_SetZLabelFormat")
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: v(*)
        end subroutine
        function get_zlabelformat_c(p,v,capacity) bind(c, name="vtkCubeAxesActor_GetZLabelFormat") result(length)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(c_char), intent(out) :: v(*)
            integer(c_int), value :: capacity
            integer(c_int) :: length
        end function
        subroutine set_xaxisvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetXAxisVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_xaxisvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetXAxisVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_xaxislabelvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetXAxisLabelVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_xaxislabelvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetXAxisLabelVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_xaxistickvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetXAxisTickVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_xaxistickvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetXAxisTickVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_xaxisminortickvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetXAxisMinorTickVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_xaxisminortickvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetXAxisMinorTickVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawxgridlines_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawXGridlines")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawxgridlines_c(p) bind(c, name="vtkCubeAxesActor_GetDrawXGridlines") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawxinnergridlines_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawXInnerGridlines")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawxinnergridlines_c(p) bind(c, name="vtkCubeAxesActor_GetDrawXInnerGridlines") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawxgridpolys_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawXGridpolys")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawxgridpolys_c(p) bind(c, name="vtkCubeAxesActor_GetDrawXGridpolys") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_yaxisvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetYAxisVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_yaxisvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetYAxisVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_yaxislabelvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetYAxisLabelVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_yaxislabelvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetYAxisLabelVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_yaxistickvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetYAxisTickVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_yaxistickvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetYAxisTickVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_yaxisminortickvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetYAxisMinorTickVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_yaxisminortickvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetYAxisMinorTickVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawygridlines_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawYGridlines")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawygridlines_c(p) bind(c, name="vtkCubeAxesActor_GetDrawYGridlines") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawyinnergridlines_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawYInnerGridlines")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawyinnergridlines_c(p) bind(c, name="vtkCubeAxesActor_GetDrawYInnerGridlines") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawygridpolys_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawYGridpolys")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawygridpolys_c(p) bind(c, name="vtkCubeAxesActor_GetDrawYGridpolys") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_zaxisvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetZAxisVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_zaxisvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetZAxisVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_zaxislabelvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetZAxisLabelVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_zaxislabelvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetZAxisLabelVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_zaxistickvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetZAxisTickVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_zaxistickvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetZAxisTickVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_zaxisminortickvisibility_c(p,v) bind(c, name="vtkCubeAxesActor_SetZAxisMinorTickVisibility")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_zaxisminortickvisibility_c(p) bind(c, name="vtkCubeAxesActor_GetZAxisMinorTickVisibility") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawzgridlines_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawZGridlines")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawzgridlines_c(p) bind(c, name="vtkCubeAxesActor_GetDrawZGridlines") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawzinnergridlines_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawZInnerGridlines")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawzinnergridlines_c(p) bind(c, name="vtkCubeAxesActor_GetDrawZInnerGridlines") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_drawzgridpolys_c(p,v) bind(c, name="vtkCubeAxesActor_SetDrawZGridpolys")
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_drawzgridpolys_c(p) bind(c, name="vtkCubeAxesActor_GetDrawZGridpolys") result(v)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_flymode_c(p,v) bind(c, name="vtkCubeAxesActor_SetFlyMode")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_flymode_c(p) bind(c, name="vtkCubeAxesActor_GetFlyMode") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_ticklocation_c(p,v) bind(c, name="vtkCubeAxesActor_SetTickLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_ticklocation_c(p) bind(c, name="vtkCubeAxesActor_GetTickLocation") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_gridlinelocation_c(p,v) bind(c, name="vtkCubeAxesActor_SetGridLineLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_gridlinelocation_c(p) bind(c, name="vtkCubeAxesActor_GetGridLineLocation") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        function gettitletextproperty_c(p,axis) bind(c, name="vtkCubeAxesActor_GetTitleTextProperty") result(q)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: axis
            type(c_ptr) :: q
        end function
        function getlabeltextproperty_c(p,axis) bind(c, name="vtkCubeAxesActor_GetLabelTextProperty") result(q)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: axis
            type(c_ptr) :: q
        end function
        function get_xaxeslinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetXAxesLinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_xaxeslinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetXAxesLinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_xaxesgridlinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetXAxesGridlinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_xaxesgridlinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetXAxesGridlinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_xaxesinnergridlinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetXAxesInnerGridlinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_xaxesinnergridlinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetXAxesInnerGridlinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_xaxesgridpolysproperty_c(p) bind(c, name="vtkCubeAxesActor_GetXAxesGridpolysProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_xaxesgridpolysproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetXAxesGridpolysProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_yaxeslinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetYAxesLinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_yaxeslinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetYAxesLinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_yaxesgridlinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetYAxesGridlinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_yaxesgridlinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetYAxesGridlinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_yaxesinnergridlinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetYAxesInnerGridlinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_yaxesinnergridlinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetYAxesInnerGridlinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_yaxesgridpolysproperty_c(p) bind(c, name="vtkCubeAxesActor_GetYAxesGridpolysProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_yaxesgridpolysproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetYAxesGridpolysProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_zaxeslinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetZAxesLinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_zaxeslinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetZAxesLinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_zaxesgridlinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetZAxesGridlinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_zaxesgridlinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetZAxesGridlinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_zaxesinnergridlinesproperty_c(p) bind(c, name="vtkCubeAxesActor_GetZAxesInnerGridlinesProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_zaxesinnergridlinesproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetZAxesInnerGridlinesProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_zaxesgridpolysproperty_c(p) bind(c, name="vtkCubeAxesActor_GetZAxesGridpolysProperty") result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_zaxesgridpolysproperty_c(p,q) bind(c, name="vtkCubeAxesActor_SetZAxesGridpolysProperty")
            import c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        subroutine visual_setscreensize_c(p,v) bind(c, name="vtkCubeAxesActor_SetScreenSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine visual_setlabeloffset_c(p,v) bind(c, name="vtkCubeAxesActor_SetLabelOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function visual_getlabeloffset_c(p) bind(c, name="vtkCubeAxesActor_GetLabelOffset") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
    end interface
contains
    ! X=0, Y=1, Z=2. Omitted labels or a null handle restore automatic labeling.
    ! A null actor or out-of-range axis leaves the actor unchanged.
    subroutine set_axis_labels(this, axis, labels)
        class(vtkCubeAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: axis
        type(vtkStringArray), optional, intent(in) :: labels
        type(c_ptr) :: handle

        handle = c_null_ptr
        if (present(labels)) handle = labels%GetInternalHandle()
        call set_axis_labels_c(this%GetInternalHandle(), int(axis,c_int), handle)
    end subroutine

    ! Adopt the retained result, replacing any previous reference. Delete or
    ! finalization releases it. Automatic labels or invalid input yield null.
    subroutine get_axis_labels(this, axis, labels_out)
        class(vtkCubeAxesActor), intent(in) :: this
        integer(ip), intent(in) :: axis
        type(vtkStringArray), intent(inout) :: labels_out
        type(c_ptr) :: retained

        retained = get_axis_labels_c(this%GetInternalHandle(), int(axis,c_int))
        call labels_out%AdoptInternalHandle(retained)
    end subroutine

    subroutine make(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine set_camera(this,camera)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkCamera), intent(in) :: camera
        if (c_associated(this%GetInternalHandle())) &
            call camera_c(this%GetInternalHandle(),camera%GetInternalHandle())
    end subroutine

    subroutine get_camera(this,camera)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkCamera), intent(inout) :: camera
        call camera%Delete()
        if (c_associated(this%GetInternalHandle())) &
            call camera%AdoptInternalHandle(get_camera_c(this%GetInternalHandle()))
    end subroutine

    subroutine set_bounds(this,bounds)
        class(vtkCubeAxesActor), intent(inout) :: this
        real(rp), intent(in) :: bounds(6)
        if (c_associated(this%GetInternalHandle())) &
            call bounds_c(this%GetInternalHandle(),real(bounds,c_double))
    end subroutine

    subroutine get_bounds(this,bounds)
        class(vtkCubeAxesActor), intent(in) :: this
        real(rp), intent(out) :: bounds(6)
        real(c_double) :: b(6)
        b = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) call get_bounds_c(this%GetInternalHandle(),b)
        bounds = real(b,rp)
    end subroutine
    subroutine set_xaxisrange(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) call set_xaxisrange_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_xaxisrange(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) call get_xaxisrange_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_xtitle(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_xtitle_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_xtitle(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_xtitle_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_xtitle_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_xunits(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_xunits_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_xunits(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_xunits_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_xunits_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_xlabelformat(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_xlabelformat_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_xlabelformat(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_xlabelformat_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_xlabelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_yaxisrange(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) call set_yaxisrange_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_yaxisrange(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) call get_yaxisrange_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_ytitle(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_ytitle_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_ytitle(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_ytitle_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_ytitle_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_yunits(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_yunits_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_yunits(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_yunits_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_yunits_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_ylabelformat(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_ylabelformat_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_ylabelformat(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_ylabelformat_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_ylabelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_zaxisrange(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) call set_zaxisrange_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_zaxisrange(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) call get_zaxisrange_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_ztitle(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_ztitle_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_ztitle(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_ztitle_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_ztitle_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_zunits(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_zunits_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_zunits(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_zunits_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_zunits_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_zlabelformat(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_zlabelformat_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_zlabelformat(this,v)
        class(vtkCubeAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(c_char), allocatable :: buffer(:)
        character(c_char) :: probe(1)
        integer(c_int) :: n, copied
        integer :: j
        n = get_zlabelformat_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_zlabelformat_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j = 1, min(n,copied)
            v(j:j) = buffer(j)
        end do
    end subroutine

    subroutine set_xaxisvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_xaxisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_xaxisvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_xaxisvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_xaxisvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetXAxisVisibility(.true.)
    end subroutine

    subroutine off_xaxisvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetXAxisVisibility(.false.)
    end subroutine

    subroutine set_xaxislabelvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_xaxislabelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_xaxislabelvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_xaxislabelvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_xaxislabelvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetXAxisLabelVisibility(.true.)
    end subroutine

    subroutine off_xaxislabelvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetXAxisLabelVisibility(.false.)
    end subroutine

    subroutine set_xaxistickvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_xaxistickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_xaxistickvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_xaxistickvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_xaxistickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetXAxisTickVisibility(.true.)
    end subroutine

    subroutine off_xaxistickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetXAxisTickVisibility(.false.)
    end subroutine

    subroutine set_xaxisminortickvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_xaxisminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_xaxisminortickvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_xaxisminortickvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_xaxisminortickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetXAxisMinorTickVisibility(.true.)
    end subroutine

    subroutine off_xaxisminortickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetXAxisMinorTickVisibility(.false.)
    end subroutine

    subroutine set_drawxgridlines(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawxgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawxgridlines(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawxgridlines_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawxgridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawXGridlines(.true.)
    end subroutine

    subroutine off_drawxgridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawXGridlines(.false.)
    end subroutine

    subroutine set_drawxinnergridlines(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawxinnergridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawxinnergridlines(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawxinnergridlines_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawxinnergridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawXInnerGridlines(.true.)
    end subroutine

    subroutine off_drawxinnergridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawXInnerGridlines(.false.)
    end subroutine

    subroutine set_drawxgridpolys(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawxgridpolys_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawxgridpolys(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawxgridpolys_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawxgridpolys(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawXGridpolys(.true.)
    end subroutine

    subroutine off_drawxgridpolys(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawXGridpolys(.false.)
    end subroutine

    subroutine set_yaxisvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_yaxisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_yaxisvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_yaxisvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_yaxisvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetYAxisVisibility(.true.)
    end subroutine

    subroutine off_yaxisvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetYAxisVisibility(.false.)
    end subroutine

    subroutine set_yaxislabelvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_yaxislabelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_yaxislabelvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_yaxislabelvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_yaxislabelvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetYAxisLabelVisibility(.true.)
    end subroutine

    subroutine off_yaxislabelvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetYAxisLabelVisibility(.false.)
    end subroutine

    subroutine set_yaxistickvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_yaxistickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_yaxistickvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_yaxistickvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_yaxistickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetYAxisTickVisibility(.true.)
    end subroutine

    subroutine off_yaxistickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetYAxisTickVisibility(.false.)
    end subroutine

    subroutine set_yaxisminortickvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_yaxisminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_yaxisminortickvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_yaxisminortickvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_yaxisminortickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetYAxisMinorTickVisibility(.true.)
    end subroutine

    subroutine off_yaxisminortickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetYAxisMinorTickVisibility(.false.)
    end subroutine

    subroutine set_drawygridlines(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawygridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawygridlines(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawygridlines_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawygridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawYGridlines(.true.)
    end subroutine

    subroutine off_drawygridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawYGridlines(.false.)
    end subroutine

    subroutine set_drawyinnergridlines(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawyinnergridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawyinnergridlines(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawyinnergridlines_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawyinnergridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawYInnerGridlines(.true.)
    end subroutine

    subroutine off_drawyinnergridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawYInnerGridlines(.false.)
    end subroutine

    subroutine set_drawygridpolys(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawygridpolys_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawygridpolys(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawygridpolys_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawygridpolys(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawYGridpolys(.true.)
    end subroutine

    subroutine off_drawygridpolys(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawYGridpolys(.false.)
    end subroutine

    subroutine set_zaxisvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_zaxisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_zaxisvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_zaxisvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_zaxisvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetZAxisVisibility(.true.)
    end subroutine

    subroutine off_zaxisvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetZAxisVisibility(.false.)
    end subroutine

    subroutine set_zaxislabelvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_zaxislabelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_zaxislabelvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_zaxislabelvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_zaxislabelvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetZAxisLabelVisibility(.true.)
    end subroutine

    subroutine off_zaxislabelvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetZAxisLabelVisibility(.false.)
    end subroutine

    subroutine set_zaxistickvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_zaxistickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_zaxistickvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_zaxistickvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_zaxistickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetZAxisTickVisibility(.true.)
    end subroutine

    subroutine off_zaxistickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetZAxisTickVisibility(.false.)
    end subroutine

    subroutine set_zaxisminortickvisibility(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_zaxisminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_zaxisminortickvisibility(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_zaxisminortickvisibility_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_zaxisminortickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetZAxisMinorTickVisibility(.true.)
    end subroutine

    subroutine off_zaxisminortickvisibility(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetZAxisMinorTickVisibility(.false.)
    end subroutine

    subroutine set_drawzgridlines(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawzgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawzgridlines(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawzgridlines_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawzgridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawZGridlines(.true.)
    end subroutine

    subroutine off_drawzgridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawZGridlines(.false.)
    end subroutine

    subroutine set_drawzinnergridlines(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawzinnergridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawzinnergridlines(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawzinnergridlines_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawzinnergridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawZInnerGridlines(.true.)
    end subroutine

    subroutine off_drawzinnergridlines(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawZInnerGridlines(.false.)
    end subroutine

    subroutine set_drawzgridpolys(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_drawzgridpolys_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_drawzgridpolys(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = get_drawzgridpolys_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine on_drawzgridpolys(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawZGridpolys(.true.)
    end subroutine

    subroutine off_drawzgridpolys(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetDrawZGridpolys(.false.)
    end subroutine

    subroutine set_flymode(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_flymode_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_flymode(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = int(get_flymode_c(this%GetInternalHandle()),ip)
    end function

    subroutine setflymodetoouteredges(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetFlyMode(VTK_FLY_OUTER_EDGES)
    end subroutine

    subroutine setflymodetoclosesttriad(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetFlyMode(VTK_FLY_CLOSEST_TRIAD)
    end subroutine

    subroutine setflymodetofurthesttriad(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetFlyMode(VTK_FLY_FURTHEST_TRIAD)
    end subroutine

    subroutine setflymodetostatictriad(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetFlyMode(VTK_FLY_STATIC_TRIAD)
    end subroutine

    subroutine setflymodetostaticedges(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetFlyMode(VTK_FLY_STATIC_EDGES)
    end subroutine

    subroutine set_ticklocation(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_ticklocation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_ticklocation(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = int(get_ticklocation_c(this%GetInternalHandle()),ip)
    end function

    subroutine setticklocationtoinside(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetTickLocation(VTK_TICKS_INSIDE)
    end subroutine

    subroutine setticklocationtooutside(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetTickLocation(VTK_TICKS_OUTSIDE)
    end subroutine

    subroutine setticklocationtoboth(this)
        class(vtkCubeAxesActor), intent(inout) :: this
        call this%SetTickLocation(VTK_TICKS_BOTH)
    end subroutine

    subroutine set_gridlinelocation(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_gridlinelocation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_gridlinelocation(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = int(get_gridlinelocation_c(this%GetInternalHandle()),ip)
    end function


    subroutine gettitletextproperty(this,axis,property)
        class(vtkCubeAxesActor), intent(in) :: this
        integer(ip), intent(in) :: axis
        type(vtkTextProperty), intent(inout) :: property
        call property%Delete()
        call property%AdoptInternalHandle(gettitletextproperty_c(this%GetInternalHandle(),int(axis,c_int)))
    end subroutine

    subroutine getlabeltextproperty(this,axis,property)
        class(vtkCubeAxesActor), intent(in) :: this
        integer(ip), intent(in) :: axis
        type(vtkTextProperty), intent(inout) :: property
        call property%Delete()
        call property%AdoptInternalHandle(getlabeltextproperty_c(this%GetInternalHandle(),int(axis,c_int)))
    end subroutine
    subroutine get_xaxeslinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_xaxeslinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_xaxeslinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_xaxeslinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_xaxesgridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_xaxesgridlinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_xaxesgridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_xaxesgridlinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_xaxesinnergridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_xaxesinnergridlinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_xaxesinnergridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_xaxesinnergridlinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_xaxesgridpolysproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_xaxesgridpolysproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_xaxesgridpolysproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_xaxesgridpolysproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_yaxeslinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_yaxeslinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_yaxeslinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_yaxeslinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_yaxesgridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_yaxesgridlinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_yaxesgridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_yaxesgridlinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_yaxesinnergridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_yaxesinnergridlinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_yaxesinnergridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_yaxesinnergridlinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_yaxesgridpolysproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_yaxesgridpolysproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_yaxesgridpolysproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_yaxesgridpolysproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_zaxeslinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_zaxeslinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_zaxeslinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_zaxeslinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_zaxesgridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_zaxesgridlinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_zaxesgridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_zaxesgridlinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_zaxesinnergridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_zaxesinnergridlinesproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_zaxesinnergridlinesproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_zaxesinnergridlinesproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine

    subroutine get_zaxesgridpolysproperty(this, property)
        class(vtkCubeAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q

        q = get_zaxesgridpolysproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine set_zaxesgridpolysproperty(this, property)
        class(vtkCubeAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: property

        call set_zaxesgridpolysproperty_c(this%GetInternalHandle(), property%GetInternalHandle())
    end subroutine
    subroutine visual_setscreensize(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_setscreensize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine
    subroutine visual_setlabeloffset(this,v)
        class(vtkCubeAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_setlabeloffset_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function visual_getlabeloffset(this) result(v)
        class(vtkCubeAxesActor), intent(in) :: this
        v = 0._rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(visual_getlabeloffset_c(this%GetInternalHandle()),rp)
    end function

end module
