module vtkProperty_m
    use iso_c_binding, only: c_ptr, c_double, c_int, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    implicit none
    private
    public :: vtkProperty

    ! Native vtkProperty.h constants (VTK 9.6).
    integer(c_int), parameter, public :: VTK_FLAT = 0_c_int
    integer(c_int), parameter, public :: VTK_GOURAUD = 1_c_int
    integer(c_int), parameter, public :: VTK_PHONG = 2_c_int
    integer(c_int), parameter, public :: VTK_PBR = 3_c_int
    integer(c_int), parameter, public :: VTK_POINTS = 0_c_int
    integer(c_int), parameter, public :: VTK_WIREFRAME = 1_c_int
    integer(c_int), parameter, public :: VTK_SURFACE = 2_c_int
    integer(c_int), parameter, public :: Point2DShapeType_Round = 0_c_int
    integer(c_int), parameter, public :: Point2DShapeType_Square = 1_c_int
    integer(c_int), parameter, public :: LineJoinType_RoundCapRoundJoin = 0_c_int
    integer(c_int), parameter, public :: LineJoinType_MiterJoin = 1_c_int
    integer(c_int), parameter, public :: LineJoinType_NoJoin = 2_c_int


    type, extends(vtkObjectHandle) :: vtkProperty
    contains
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
    end interface
contains
    subroutine property_new(this)
        class(vtkProperty), intent(inout) :: this
        call this%AdoptInternalHandle(property_create_c())
    end subroutine
    subroutine property_surface(this)
        class(vtkProperty), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call property_rep_c(this%GetInternalHandle(), VTK_SURFACE)
    end subroutine
    subroutine property_wireframe(this)
        class(vtkProperty), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call property_rep_c(this%GetInternalHandle(), VTK_WIREFRAME)
    end subroutine
    subroutine property_points(this)
        class(vtkProperty), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call property_rep_c(this%GetInternalHandle(), VTK_POINTS)
    end subroutine
    function property_get_representation(this) result(mode)
        class(vtkProperty), intent(in) :: this
        integer :: mode
        mode = -1
        if (c_associated(this%GetInternalHandle())) mode = property_get_rep_c(this%GetInternalHandle())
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
        real(c_double), intent(in) :: rgb(3)
        if (c_associated(this%GetInternalHandle())) call property_color_c(this%GetInternalHandle(), rgb)
    end subroutine
    subroutine property_get_edge_color(this, rgb)
        class(vtkProperty), intent(in) :: this
        real(c_double), intent(out) :: rgb(3)
        rgb = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) call property_get_edge_color_c(this%GetInternalHandle(), rgb)
    end subroutine

    ! Native vtkProperty methods; not ForVtk-specific helpers.
    subroutine property_set_opacity(this, opacity)
        class(vtkProperty), intent(inout) :: this
        real(c_double), intent(in) :: opacity

        if (c_associated(this%GetInternalHandle())) then
            call property_set_opacity_c(this%GetInternalHandle(), opacity)
        end if
    end subroutine property_set_opacity

    function property_get_opacity(this) result(opacity)
        class(vtkProperty), intent(in) :: this
        real(c_double) :: opacity

        opacity = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) then
            opacity = property_get_opacity_c(this%GetInternalHandle())
        end if
    end function property_get_opacity

    subroutine property_set_color(this, rgb)
        class(vtkProperty), intent(inout) :: this
        real(c_double), intent(in) :: rgb(3)

        if (c_associated(this%GetInternalHandle())) then
            call property_set_color_c(this%GetInternalHandle(), rgb)
        end if
    end subroutine property_set_color

    subroutine property_get_color(this, rgb)
        class(vtkProperty), intent(in) :: this
        real(c_double), intent(out) :: rgb(3)

        rgb = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) then
            call property_get_color_c(this%GetInternalHandle(), rgb)
        end if
    end subroutine property_get_color

end module vtkProperty_m
