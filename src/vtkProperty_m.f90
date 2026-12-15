module vtkProperty_m
    use iso_c_binding, only: c_ptr, c_double, c_int, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtk_precision_m, only: rp, ip
    implicit none
    private
    public :: vtkProperty

    ! Native vtkProperty.h constants (VTK 9.6).
    integer(ip), parameter, public :: VTK_FLAT = 0_ip
    integer(ip), parameter, public :: VTK_GOURAUD = 1_ip
    integer(ip), parameter, public :: VTK_PHONG = 2_ip
    integer(ip), parameter, public :: VTK_PBR = 3_ip
    integer(ip), parameter, public :: VTK_POINTS = 0_ip
    integer(ip), parameter, public :: VTK_WIREFRAME = 1_ip
    integer(ip), parameter, public :: VTK_SURFACE = 2_ip
    integer(ip), parameter, public :: Point2DShapeType_Round = 0_ip
    integer(ip), parameter, public :: Point2DShapeType_Square = 1_ip
    integer(ip), parameter, public :: LineJoinType_RoundCapRoundJoin = 0_ip
    integer(ip), parameter, public :: LineJoinType_MiterJoin = 1_ip
    integer(ip), parameter, public :: LineJoinType_NoJoin = 2_ip


    type, extends(vtkObjectHandle) :: vtkProperty
    contains
        procedure :: SetDiffuse => visual_setdiffuse
        procedure :: GetDiffuse => visual_getdiffuse
        procedure :: SetAmbient => visual_setambient
        procedure :: GetAmbient => visual_getambient
        procedure :: SetSpecular => visual_setspecular
        procedure :: GetSpecular => visual_getspecular
        procedure :: SetSpecularPower => visual_setspecular_power
        procedure :: GetSpecularPower => visual_getspecular_power
        procedure :: New => property_new
        procedure :: SetRepresentationToSurface => property_surface
        procedure :: SetRepresentationToWireframe => property_wireframe
        procedure :: SetRepresentationToPoints => property_points
        procedure :: GetRepresentation => property_get_representation
        procedure :: SetEdgeVisibility => property_set_edge_visibility
        procedure :: GetEdgeVisibility => property_get_edge_visibility
        procedure :: SetEdgeColor => property_set_edge_color
        procedure :: GetEdgeColor => property_get_edge_color
        procedure :: SetOpacity => property_set_opacity
        procedure :: GetOpacity => property_get_opacity
        procedure :: SetColor => property_set_color
        procedure :: GetColor => property_get_color
        procedure :: SetLineWidth => set_line_width
        procedure :: GetLineWidth => get_line_width

        procedure :: SetPointSize => set_point_size
        procedure :: GetPointSize => get_point_size
        procedure :: SetLighting => set_lighting
        procedure :: GetLighting => get_lighting
        procedure :: LightingOn => lighting_on
        procedure :: LightingOff => lighting_off
    end type

    interface
        function property_create_c() bind(c, name='fv_property_new') result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine property_rep_c(p, mode) bind(c, name='fv_property_set_rep')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: mode
        end subroutine
        function property_get_rep_c(p) bind(c, name='fv_property_get_rep') result(mode)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: mode
        end function
        subroutine property_edges_c(p, enabled) bind(c, name='fv_property_set_edges')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function property_get_edges_c(p) bind(c, name='fv_property_get_edges') result(enabled)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine property_color_c(p, rgb) bind(c, name='fv_property_set_edge_color')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: rgb(3)
        end subroutine
        subroutine property_get_edge_color_c(p, rgb) bind(c, name='fv_property_get_edge_color')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: rgb(3)
        end subroutine
        subroutine property_set_opacity_c(handle, opacity) bind(c, name='vtkProperty_SetOpacity')
            import :: c_ptr, c_double
            type(c_ptr), value :: handle
            real(c_double), value :: opacity
        end subroutine

        function property_get_opacity_c(handle) bind(c, name='vtkProperty_GetOpacity') result(opacity)
            import :: c_ptr, c_double
            type(c_ptr), value :: handle
            real(c_double) :: opacity
        end function

        subroutine property_set_color_c(handle, rgb) bind(c, name='vtkProperty_SetColor')
            import :: c_ptr, c_double
            type(c_ptr), value :: handle
            real(c_double), intent(in) :: rgb(3)
        end subroutine

        subroutine property_get_color_c(handle, rgb) bind(c, name='vtkProperty_GetColor')
            import :: c_ptr, c_double
            type(c_ptr), value :: handle
            real(c_double), intent(out) :: rgb(3)
        end subroutine
        subroutine set_line_width_c(p,v) bind(c, name="vtkProperty_SetLineWidth")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_line_width_c(p) bind(c, name="vtkProperty_GetLineWidth") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function

        subroutine set_point_size_c(p,v) bind(c, name="vtkProperty_SetPointSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_point_size_c(p) bind(c, name="vtkProperty_GetPointSize") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine visual_setambient_c(p,v) bind(c, name="vtkProperty_SetAmbient")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function visual_getambient_c(p) bind(c, name="vtkProperty_GetAmbient") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine visual_setspecular_c(p,v) bind(c, name="vtkProperty_SetSpecular")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function visual_getspecular_c(p) bind(c, name="vtkProperty_GetSpecular") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine visual_setspecular_power_c(p,v) bind(c, name="vtkProperty_SetSpecularPower")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function visual_getspecular_power_c(p) bind(c, name="vtkProperty_GetSpecularPower") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine visual_setdiffuse_c(p,v) bind(c, name="vtkProperty_SetDiffuse")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function visual_getdiffuse_c(p) bind(c, name="vtkProperty_GetDiffuse") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_lighting_c(p, enabled) bind(c, name="vtkProperty_SetLighting")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_lighting_c(p) bind(c, name="vtkProperty_GetLighting") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine lighting_on_c(p) bind(c, name="vtkProperty_LightingOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine lighting_off_c(p) bind(c, name="vtkProperty_LightingOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
    end interface
contains
    subroutine property_new(this)
        class(vtkProperty), intent(inout) :: this
        call this%AdoptInternalHandle(property_create_c())
    end subroutine
    subroutine property_surface(this)
        class(vtkProperty), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call property_rep_c(this%GetInternalHandle(), int(VTK_SURFACE, c_int))
    end subroutine
    subroutine property_wireframe(this)
        class(vtkProperty), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call property_rep_c(this%GetInternalHandle(), int(VTK_WIREFRAME, c_int))
    end subroutine
    subroutine property_points(this)
        class(vtkProperty), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call property_rep_c(this%GetInternalHandle(), int(VTK_POINTS, c_int))
    end subroutine
    function property_get_representation(this) result(mode)
        class(vtkProperty), intent(in) :: this
        integer(ip) :: mode
        mode = -1_ip
        if (c_associated(this%GetInternalHandle())) mode = int(property_get_rep_c(this%GetInternalHandle()), ip)
    end function
    subroutine property_set_edge_visibility(this, enabled)
        class(vtkProperty), intent(inout) :: this
        logical, intent(in) :: enabled
        if (c_associated(this%GetInternalHandle())) call property_edges_c(this%GetInternalHandle(), merge(1_c_int, &
        & 0_c_int, enabled))
    end subroutine
    function property_get_edge_visibility(this) result(enabled)
        class(vtkProperty), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (c_associated(this%GetInternalHandle())) enabled = property_get_edges_c(this%GetInternalHandle()) /= 0
    end function
    subroutine property_set_edge_color(this, rgb)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: rgb(3)
        if (c_associated(this%GetInternalHandle())) call property_color_c(this%GetInternalHandle(), real(rgb, c_double))
    end subroutine
    subroutine property_get_edge_color(this, rgb)
        class(vtkProperty), intent(in) :: this
        real(rp), intent(out) :: rgb(3)
        real(c_double) :: native_rgb(3)
        rgb = 0.0_rp
        if (c_associated(this%GetInternalHandle())) then
            call property_get_edge_color_c(this%GetInternalHandle(), native_rgb)
            rgb = real(native_rgb, rp)
        end if
    end subroutine

    ! Native vtkProperty methods; not ForVtk-specific helpers.
    subroutine property_set_opacity(this, opacity)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: opacity

        if (c_associated(this%GetInternalHandle())) then
            call property_set_opacity_c(this%GetInternalHandle(), real(opacity, c_double))
        end if
    end subroutine property_set_opacity

    function property_get_opacity(this) result(opacity)
        class(vtkProperty), intent(in) :: this
        real(rp) :: opacity

        opacity = 0.0_rp
        if (c_associated(this%GetInternalHandle())) then
            opacity = real(property_get_opacity_c(this%GetInternalHandle()), rp)
        end if
    end function property_get_opacity

    subroutine property_set_color(this, rgb)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: rgb(3)

        if (c_associated(this%GetInternalHandle())) then
            call property_set_color_c(this%GetInternalHandle(), real(rgb, c_double))
        end if
    end subroutine property_set_color

    subroutine property_get_color(this, rgb)
        class(vtkProperty), intent(in) :: this
        real(rp), intent(out) :: rgb(3)
        real(c_double) :: native_rgb(3)

        rgb = 0.0_rp
        if (c_associated(this%GetInternalHandle())) then
            call property_get_color_c(this%GetInternalHandle(), native_rgb)
            rgb = real(native_rgb, rp)
        end if
    end subroutine property_get_color

    subroutine set_line_width(this,v)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: v

        call set_line_width_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    real(rp) function get_line_width(this) result(v)
        class(vtkProperty), intent(in) :: this

        v = real(get_line_width_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_point_size(this,v)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: v

        call set_point_size_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    real(rp) function get_point_size(this) result(v)
        class(vtkProperty), intent(in) :: this

        v = real(get_point_size_c(this%GetInternalHandle()),rp)
    end function
    subroutine visual_setambient(this,v)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_setambient_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function visual_getambient(this) result(v)
        class(vtkProperty), intent(in) :: this
        v = 0._rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(visual_getambient_c(this%GetInternalHandle()),rp)
    end function

    subroutine visual_setspecular(this,v)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_setspecular_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function visual_getspecular(this) result(v)
        class(vtkProperty), intent(in) :: this
        v = 0._rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(visual_getspecular_c(this%GetInternalHandle()),rp)
    end function

    subroutine visual_setspecular_power(this,v)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_setspecular_power_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function visual_getspecular_power(this) result(v)
        class(vtkProperty), intent(in) :: this
        v = 0._rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(visual_getspecular_power_c(this%GetInternalHandle()),rp)
    end function

    subroutine visual_setdiffuse(this,v)
        class(vtkProperty), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_setdiffuse_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function visual_getdiffuse(this) result(v)
        class(vtkProperty), intent(in) :: this
        v = 0._rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(visual_getdiffuse_c(this%GetInternalHandle()),rp)
    end function


    subroutine set_lighting(this, enabled)
        class(vtkProperty), intent(inout) :: this
        logical, intent(in) :: enabled

        if (.not. c_associated(this%GetInternalHandle())) return
        call set_lighting_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    logical function get_lighting(this) result(enabled)
        class(vtkProperty), intent(in) :: this

        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_lighting_c(this%GetInternalHandle()) /= 0
    end function

    subroutine lighting_on(this)
        class(vtkProperty), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call lighting_on_c(this%GetInternalHandle())
    end subroutine

    subroutine lighting_off(this)
        class(vtkProperty), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call lighting_off_c(this%GetInternalHandle())
    end subroutine
end module vtkProperty_m
