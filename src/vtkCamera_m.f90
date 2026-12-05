module vtkCamera_m
    use iso_c_binding, only: c_ptr, c_associated, c_double, c_int
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtk_precision_m, only: rp
    implicit none
    private
    public :: vtkCamera

    type, extends(vtkObjectHandle) :: vtkCamera
    contains
        procedure :: SetClippingRange => set_clipping_range
        procedure :: GetClippingRange => get_clipping_range
        procedure :: ParallelProjectionOn => parallel_on
        procedure :: SetParallelScale => set_parallel_scale
        procedure :: GetParallelScale => get_parallel_scale
        procedure :: Zoom => visual_zoom
        procedure :: Elevation => visual_elevation
        procedure :: Azimuth => visual_azimuth
        procedure, private :: set_position_array
        procedure, private :: set_position_xyz
        generic :: SetPosition => set_position_array, set_position_xyz
        procedure :: GetPosition => get_position
        procedure, private :: set_focal_point_array
        procedure, private :: set_focal_point_xyz
        generic :: SetFocalPoint => set_focal_point_array, set_focal_point_xyz
        procedure :: GetFocalPoint => get_focal_point
        procedure, private :: set_view_up_array
        procedure, private :: set_view_up_xyz
        generic :: SetViewUp => set_view_up_array, set_view_up_xyz
        procedure :: GetViewUp => get_view_up
        procedure :: GetDirectionOfProjection => get_direction
        procedure :: SetDistance => set_distance
        procedure :: GetDistance => get_distance
        procedure :: OrthogonalizeViewUp => orthogonalize
        procedure :: SetParallelProjection => set_projection
        procedure :: GetParallelProjection => get_projection
        procedure :: ParallelProjectionOff => parallel_off
        procedure :: New => make
    end type

    interface
        function new_c() bind(c, name="vtkCamera_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine visual_azimuth_c(p,v) bind(c, name="vtkCamera_Azimuth")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine visual_elevation_c(p,v) bind(c, name="vtkCamera_Elevation")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine visual_zoom_c(p,v) bind(c, name="vtkCamera_Zoom")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine set_range_c(p,v) bind(c,name="vtkCamera_SetClippingRange")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_range_c(p,v) bind(c,name="vtkCamera_GetClippingRange")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine parallel_on_c(p) bind(c,name="vtkCamera_ParallelProjectionOn")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_scale_c(p,v) bind(c,name="vtkCamera_SetParallelScale")
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_scale_c(p) bind(c,name="vtkCamera_GetParallelScale") result(v)
            import c_ptr,c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_position_c(p, v) bind(c, name="vtkCamera_SetPosition")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine

        subroutine get_position_c(p, v) bind(c, name="vtkCamera_GetPosition")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine

        subroutine set_focal_point_c(p, v) bind(c, name="vtkCamera_SetFocalPoint")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine

        subroutine get_focal_point_c(p, v) bind(c, name="vtkCamera_GetFocalPoint")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine

        subroutine set_view_up_c(p, v) bind(c, name="vtkCamera_SetViewUp")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine

        subroutine get_view_up_c(p, v) bind(c, name="vtkCamera_GetViewUp")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine

        subroutine get_direction_c(p, v) bind(c, name="vtkCamera_GetDirectionOfProjection")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine

        subroutine set_distance_c(p, v) bind(c, name="vtkCamera_SetDistance")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        function get_distance_c(p) bind(c, name="vtkCamera_GetDistance") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function

        subroutine orthogonalize_c(p) bind(c, name="vtkCamera_OrthogonalizeViewUp")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine

        subroutine set_projection_c(p, v) bind(c, name="vtkCamera_SetParallelProjection")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine

        function get_projection_c(p) bind(c, name="vtkCamera_GetParallelProjection") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function

        subroutine parallel_off_c(p) bind(c, name="vtkCamera_ParallelProjectionOff")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
    end interface
contains
    subroutine make(this)
        class(vtkCamera), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine
    subroutine visual_azimuth(this,v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_azimuth_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine
    subroutine visual_elevation(this,v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_elevation_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine
    subroutine visual_zoom(this,v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call visual_zoom_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine
    subroutine set_clipping_range(this,v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) &
            call set_range_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_clipping_range(this,v)
        class(vtkCamera), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_range_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine
    subroutine parallel_on(this)
        class(vtkCamera), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) &
            call parallel_on_c(this%GetInternalHandle())
    end subroutine

    subroutine set_parallel_scale(this,v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_scale_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    function get_parallel_scale(this) result(v)
        class(vtkCamera), intent(in) :: this
        real(rp) :: v
        v = 0._rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(get_scale_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_position_array(this, v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v(3)

        if (c_associated(this%GetInternalHandle())) &
            call set_position_c(this%GetInternalHandle(), real(v, c_double))
    end subroutine

    subroutine set_position_xyz(this, x, y, z)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: x, y, z

        call this%set_position_array([x, y, z])
    end subroutine

    subroutine get_position(this, v)
        class(vtkCamera), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_position_c(this%GetInternalHandle(), tmp)
        v = real(tmp, rp)
    end subroutine

    subroutine set_focal_point_array(this, v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v(3)

        if (c_associated(this%GetInternalHandle())) &
            call set_focal_point_c(this%GetInternalHandle(), real(v, c_double))
    end subroutine

    subroutine set_focal_point_xyz(this, x, y, z)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: x, y, z

        call this%set_focal_point_array([x, y, z])
    end subroutine

    subroutine get_focal_point(this, v)
        class(vtkCamera), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_focal_point_c(this%GetInternalHandle(), tmp)
        v = real(tmp, rp)
    end subroutine

    subroutine set_view_up_array(this, v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v(3)

        if (c_associated(this%GetInternalHandle())) &
            call set_view_up_c(this%GetInternalHandle(), real(v, c_double))
    end subroutine

    subroutine set_view_up_xyz(this, x, y, z)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: x, y, z

        call this%set_view_up_array([x, y, z])
    end subroutine

    subroutine get_view_up(this, v)
        class(vtkCamera), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_view_up_c(this%GetInternalHandle(), tmp)
        v = real(tmp, rp)
    end subroutine

    subroutine get_direction(this, v)
        class(vtkCamera), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)

        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_direction_c(this%GetInternalHandle(), tmp)
        v = real(tmp, rp)
    end subroutine

    subroutine set_distance(this, v)
        class(vtkCamera), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_distance_c(this%GetInternalHandle(), real(v, c_double))
    end subroutine

    function get_distance(this) result(v)
        class(vtkCamera), intent(in) :: this
        real(rp) :: v

        v = 0._rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(get_distance_c(this%GetInternalHandle()), rp)
    end function

    subroutine orthogonalize(this)
        class(vtkCamera), intent(inout) :: this

        if (c_associated(this%GetInternalHandle())) &
            call orthogonalize_c(this%GetInternalHandle())
    end subroutine

    subroutine set_projection(this, v)
        class(vtkCamera), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_projection_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
    end subroutine

    function get_projection(this) result(v)
        class(vtkCamera), intent(in) :: this
        logical :: v

        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_projection_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine parallel_off(this)
        class(vtkCamera), intent(inout) :: this

        if (c_associated(this%GetInternalHandle())) &
            call parallel_off_c(this%GetInternalHandle())
    end subroutine
end module
