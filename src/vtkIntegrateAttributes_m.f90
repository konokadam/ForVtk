! Native-style vtkIntegrateAttributes OOP binding.
! Integrate a volume grid or a polygonal surface into a single output grid.
module vtkIntegrateAttributes_m
    use iso_c_binding, only: c_ptr, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPolyData_m, only: vtkPolyData
    implicit none
    private
    public :: vtkIntegrateAttributes

    type, extends(vtkObjectHandle) :: vtkIntegrateAttributes
    contains
        procedure :: New => integrate_new
        procedure, private :: integrate_set_surface, integrate_set_grid
        generic :: SetInputData => integrate_set_surface, integrate_set_grid
        procedure :: Update => integrate_update
        procedure :: GetOutput => integrate_get_output
    end type

    interface
        function new_c() bind(c, name="vtkIntegrateAttributes_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkIntegrateAttributes_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkIntegrateAttributes_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkIntegrateAttributes_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
    end interface
contains
    subroutine integrate_new(this)
        class(vtkIntegrateAttributes), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine integrate_set_surface(this, data)
        class(vtkIntegrateAttributes), intent(inout) :: this
        type(vtkPolyData), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine integrate_set_grid(this, data)
        class(vtkIntegrateAttributes), intent(inout) :: this
        type(vtkUnstructuredGrid), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine integrate_update(this)
        class(vtkIntegrateAttributes), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine integrate_get_output(this, data)
        class(vtkIntegrateAttributes), intent(in) :: this
        type(vtkUnstructuredGrid), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine
end module
