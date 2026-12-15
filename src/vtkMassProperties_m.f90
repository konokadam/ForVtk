module vtkMassProperties_m
    use iso_c_binding, only: c_ptr, c_associated, c_double
    use vtk_precision_m, only: rp
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkPolyData_m, only: vtkPolyData
    implicit none
    private
    public :: vtkMassProperties

    type, extends(vtkObjectHandle) :: vtkMassProperties
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input
        procedure :: Update => filter_update
        procedure :: GetSurfaceArea => get_surface_area
        procedure :: GetVolume => get_volume
        procedure :: GetVolumeProjected => get_volume_projected
        procedure :: GetVolumeX => get_volume_x
        procedure :: GetVolumeY => get_volume_y
        procedure :: GetVolumeZ => get_volume_z
        procedure :: GetMinCellArea => get_min_cell_area
        procedure :: GetMaxCellArea => get_max_cell_area
    end type

    interface
        function new_c() bind(c, name="vtkMassProperties_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkMassProperties_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkMassProperties_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function get_surface_area_c(p) bind(c, name="vtkMassProperties_GetSurfaceArea") result(value)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: value
        end function
        function get_volume_c(p) bind(c, name="vtkMassProperties_GetVolume") result(value)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: value
        end function
        function get_volume_projected_c(p) bind(c, name="vtkMassProperties_GetVolumeProjected") result(value)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: value
        end function
        function get_volume_x_c(p) bind(c, name="vtkMassProperties_GetVolumeX") result(value)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: value
        end function
        function get_volume_y_c(p) bind(c, name="vtkMassProperties_GetVolumeY") result(value)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: value
        end function
        function get_volume_z_c(p) bind(c, name="vtkMassProperties_GetVolumeZ") result(value)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: value
        end function
        function get_min_cell_area_c(p) bind(c, name="vtkMassProperties_GetMinCellArea") result(value)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: value
        end function
        function get_max_cell_area_c(p) bind(c, name="vtkMassProperties_GetMaxCellArea") result(value)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: value
        end function
    end interface
contains
    subroutine filter_new(this)
        class(vtkMassProperties), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input(this, data)
        class(vtkMassProperties), intent(inout) :: this
        type(vtkPolyData), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_update(this)
        class(vtkMassProperties), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    function get_surface_area(this) result(value)
        class(vtkMassProperties), intent(in) :: this
        real(rp) :: value

        value = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        value = real(get_surface_area_c(this%GetInternalHandle()), rp)
    end function

    function get_volume(this) result(value)
        class(vtkMassProperties), intent(in) :: this
        real(rp) :: value

        value = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        value = real(get_volume_c(this%GetInternalHandle()), rp)
    end function

    function get_volume_projected(this) result(value)
        class(vtkMassProperties), intent(in) :: this
        real(rp) :: value

        value = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        value = real(get_volume_projected_c(this%GetInternalHandle()), rp)
    end function

    function get_volume_x(this) result(value)
        class(vtkMassProperties), intent(in) :: this
        real(rp) :: value

        value = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        value = real(get_volume_x_c(this%GetInternalHandle()), rp)
    end function

    function get_volume_y(this) result(value)
        class(vtkMassProperties), intent(in) :: this
        real(rp) :: value

        value = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        value = real(get_volume_y_c(this%GetInternalHandle()), rp)
    end function

    function get_volume_z(this) result(value)
        class(vtkMassProperties), intent(in) :: this
        real(rp) :: value

        value = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        value = real(get_volume_z_c(this%GetInternalHandle()), rp)
    end function

    function get_min_cell_area(this) result(value)
        class(vtkMassProperties), intent(in) :: this
        real(rp) :: value

        value = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        value = real(get_min_cell_area_c(this%GetInternalHandle()), rp)
    end function

    function get_max_cell_area(this) result(value)
        class(vtkMassProperties), intent(in) :: this
        real(rp) :: value

        value = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        value = real(get_max_cell_area_c(this%GetInternalHandle()), rp)
    end function

end module vtkMassProperties_m
