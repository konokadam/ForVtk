module vtkConnectivityFilter_m
    use iso_c_binding, only: c_ptr, c_associated, c_int
    use vtk_precision_m, only: ip
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkPolyData_m, only: vtkPolyData
    implicit none
    private
    public :: vtkConnectivityFilter

    type, extends(vtkObjectHandle) :: vtkConnectivityFilter
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input
        procedure :: Update => filter_update
        procedure :: GetOutput => filter_get_output
        procedure :: SetColorRegions => set_coloring
        procedure :: GetColorRegions => get_coloring
        procedure :: ColorRegionsOn => coloring_on
        procedure :: ColorRegionsOff => coloring_off
        procedure :: SetExtractionModeToAllRegions => all_regions
        procedure :: SetExtractionModeToLargestRegion => largest_region
        procedure :: GetNumberOfExtractedRegions => region_count
    end type

    interface
        function new_c() bind(c, name="vtkConnectivityFilter_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkConnectivityFilter_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkConnectivityFilter_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkConnectivityFilter_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
        subroutine set_coloring_c(p, enabled) bind(c, name="vtkConnectivityFilter_SetColorRegions")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_coloring_c(p) bind(c, name="vtkConnectivityFilter_GetColorRegions") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine coloring_on_c(p) bind(c, name="vtkConnectivityFilter_ColorRegionsOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine coloring_off_c(p) bind(c, name="vtkConnectivityFilter_ColorRegionsOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine all_regions_c(p) bind(c, name="vtkConnectivityFilter_SetExtractionModeToAllRegions")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine largest_region_c(p) bind(c, name="vtkConnectivityFilter_SetExtractionModeToLargestRegion")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function count_c(p) bind(c, name="vtkConnectivityFilter_GetNumberOfExtractedRegions") result(n)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: n
        end function
    end interface
contains
    subroutine filter_new(this)
        class(vtkConnectivityFilter), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input(this, data)
        class(vtkConnectivityFilter), intent(inout) :: this
        type(vtkPolyData), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_update(this)
        class(vtkConnectivityFilter), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine filter_get_output(this, data)
        class(vtkConnectivityFilter), intent(in) :: this
        type(vtkPolyData), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine

    subroutine set_coloring(this, enabled)
        class(vtkConnectivityFilter), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_coloring_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_coloring(this) result(enabled)
        class(vtkConnectivityFilter), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_coloring_c(this%GetInternalHandle()) /= 0
    end function

    subroutine coloring_on(this)
        class(vtkConnectivityFilter), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call coloring_on_c(this%GetInternalHandle())
    end subroutine

    subroutine coloring_off(this)
        class(vtkConnectivityFilter), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call coloring_off_c(this%GetInternalHandle())
    end subroutine

    subroutine all_regions(this)
        class(vtkConnectivityFilter), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call all_regions_c(this%GetInternalHandle())
    end subroutine

    subroutine largest_region(this)
        class(vtkConnectivityFilter), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call largest_region_c(this%GetInternalHandle())
    end subroutine

    function region_count(this) result(n)
        class(vtkConnectivityFilter), intent(in) :: this
        integer(ip) :: n

        n = 0_ip
        if (.not. c_associated(this%GetInternalHandle())) return
        n = int(count_c(this%GetInternalHandle()), ip)
    end function
end module vtkConnectivityFilter_m
