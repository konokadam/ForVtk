! Native-style vtkProbeFilter OOP binding (Stage14K20DS).
! Source: vtkUnstructuredGrid; sampling input/output: vtkPolyData.
module vtkProbeFilter_m
    use iso_c_binding, only: c_ptr, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPolyData_m, only: vtkPolyData
    implicit none
    private
    public :: vtkProbeFilter

    type, extends(vtkObjectHandle) :: vtkProbeFilter
    contains
        procedure :: New => probe_new
        procedure :: SetInputData => probe_set_input_data
        procedure :: SetSourceData => probe_set_source_data
        procedure :: Update => probe_update
        procedure :: GetOutput => probe_get_output
    end type

    interface
        function new_c() bind(c, name="vtkProbeFilter_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkProbeFilter_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine source_c(p, data) bind(c, name="vtkProbeFilter_SetSourceData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkProbeFilter_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkProbeFilter_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
    end interface
contains
    subroutine probe_new(this)
        class(vtkProbeFilter), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine probe_set_input_data(this, data)
        class(vtkProbeFilter), intent(inout) :: this
        type(vtkPolyData), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine probe_set_source_data(this, data)
        class(vtkProbeFilter), intent(inout) :: this
        type(vtkUnstructuredGrid), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call source_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine probe_update(this)
        class(vtkProbeFilter), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine probe_get_output(this, data)
        class(vtkProbeFilter), intent(in) :: this
        type(vtkPolyData), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine
end module
