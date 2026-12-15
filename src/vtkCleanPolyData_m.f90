module vtkCleanPolyData_m
    use iso_c_binding, only: c_ptr, c_associated, c_int, c_double
    use vtk_precision_m, only: rp
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkPolyData_m, only: vtkPolyData
    implicit none
    private
    public :: vtkCleanPolyData

    type, extends(vtkObjectHandle) :: vtkCleanPolyData
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input
        procedure :: Update => filter_update
        procedure :: GetOutput => filter_get_output
        procedure :: SetTolerance => set_tolerance
        procedure :: GetTolerance => get_tolerance
        procedure :: SetAbsoluteTolerance => set_absolute_tolerance
        procedure :: GetAbsoluteTolerance => get_absolute_tolerance
        procedure :: SetPointMerging => set_merging
        procedure :: GetPointMerging => get_merging
        procedure :: PointMergingOn => merging_on
        procedure :: PointMergingOff => merging_off
        procedure :: SetToleranceIsAbsolute => set_absolute_mode
        procedure :: GetToleranceIsAbsolute => get_absolute_mode
        procedure :: ToleranceIsAbsoluteOn => absolute_mode_on
        procedure :: ToleranceIsAbsoluteOff => absolute_mode_off
    end type

    interface
        function new_c() bind(c, name="vtkCleanPolyData_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkCleanPolyData_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkCleanPolyData_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkCleanPolyData_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
        subroutine set_tolerance_c(p, value) bind(c, name="vtkCleanPolyData_SetTolerance")
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: value
        end subroutine
        function get_tolerance_c(p) bind(c, name="vtkCleanPolyData_GetTolerance") result(tolerance)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: tolerance
        end function
        subroutine set_absolute_tolerance_c(p, value) bind(c, name="vtkCleanPolyData_SetAbsoluteTolerance")
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: value
        end subroutine
        function get_absolute_tolerance_c(p) bind(c, name="vtkCleanPolyData_GetAbsoluteTolerance") result(absolute_tolerance)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: absolute_tolerance
        end function
        subroutine set_merging_c(p, enabled) bind(c, name="vtkCleanPolyData_SetPointMerging")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_merging_c(p) bind(c, name="vtkCleanPolyData_GetPointMerging") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine merging_on_c(p) bind(c, name="vtkCleanPolyData_PointMergingOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine merging_off_c(p) bind(c, name="vtkCleanPolyData_PointMergingOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_absolute_mode_c(p, enabled) bind(c, name="vtkCleanPolyData_SetToleranceIsAbsolute")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_absolute_mode_c(p) bind(c, name="vtkCleanPolyData_GetToleranceIsAbsolute") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine absolute_mode_on_c(p) bind(c, name="vtkCleanPolyData_ToleranceIsAbsoluteOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine absolute_mode_off_c(p) bind(c, name="vtkCleanPolyData_ToleranceIsAbsoluteOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
    end interface
contains
    subroutine filter_new(this)
        class(vtkCleanPolyData), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input(this, data)
        class(vtkCleanPolyData), intent(inout) :: this
        type(vtkPolyData), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_update(this)
        class(vtkCleanPolyData), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine filter_get_output(this, data)
        class(vtkCleanPolyData), intent(in) :: this
        type(vtkPolyData), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine

    subroutine set_tolerance(this, tolerance)
        class(vtkCleanPolyData), intent(inout) :: this
        real(rp), intent(in) :: tolerance
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_tolerance_c(this%GetInternalHandle(), real(tolerance, c_double))
    end subroutine

    function get_tolerance(this) result(tolerance)
        class(vtkCleanPolyData), intent(in) :: this
        real(rp) :: tolerance
        tolerance = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        tolerance = real(get_tolerance_c(this%GetInternalHandle()), rp)
    end function

    subroutine set_absolute_tolerance(this, absolute_tolerance)
        class(vtkCleanPolyData), intent(inout) :: this
        real(rp), intent(in) :: absolute_tolerance
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_absolute_tolerance_c(this%GetInternalHandle(), real(absolute_tolerance, c_double))
    end subroutine

    function get_absolute_tolerance(this) result(absolute_tolerance)
        class(vtkCleanPolyData), intent(in) :: this
        real(rp) :: absolute_tolerance
        absolute_tolerance = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        absolute_tolerance = real(get_absolute_tolerance_c(this%GetInternalHandle()), rp)
    end function

    subroutine set_merging(this, enabled)
        class(vtkCleanPolyData), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_merging_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_merging(this) result(enabled)
        class(vtkCleanPolyData), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_merging_c(this%GetInternalHandle()) /= 0
    end function

    subroutine merging_on(this)
        class(vtkCleanPolyData), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call merging_on_c(this%GetInternalHandle())
    end subroutine

    subroutine merging_off(this)
        class(vtkCleanPolyData), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call merging_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_absolute_mode(this, enabled)
        class(vtkCleanPolyData), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_absolute_mode_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_absolute_mode(this) result(enabled)
        class(vtkCleanPolyData), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_absolute_mode_c(this%GetInternalHandle()) /= 0
    end function

    subroutine absolute_mode_on(this)
        class(vtkCleanPolyData), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call absolute_mode_on_c(this%GetInternalHandle())
    end subroutine

    subroutine absolute_mode_off(this)
        class(vtkCleanPolyData), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call absolute_mode_off_c(this%GetInternalHandle())
    end subroutine

end module vtkCleanPolyData_m
