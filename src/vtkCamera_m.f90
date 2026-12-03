module vtkCamera_m
    use iso_c_binding, only: c_ptr, c_associated, c_double
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtk_precision_m, only: rp
    implicit none
    private
    public :: vtkCamera

    type, extends(vtkObjectHandle) :: vtkCamera
    contains
        procedure :: Zoom => visual_zoom
        procedure :: Elevation => visual_elevation
        procedure :: Azimuth => visual_azimuth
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
end module
