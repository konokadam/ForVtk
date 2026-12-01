! Stage14K20EG: native-style OOP binding to vtkCellDataToPointData.
! Cell arrays are averaged onto incident points by VTK; values are interpolated,
! not guaranteed to reproduce the original cell values at each point.
module vtkCellDataToPointData_m
    use iso_c_binding, only: c_ptr, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none
    private
    public :: vtkCellDataToPointData

    type, extends(vtkObjectHandle) :: vtkCellDataToPointData
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input_data
        procedure :: Update => filter_update
        procedure :: GetOutput => filter_get_output
        procedure :: PassCellDataOn => filter_pass_cell_data_on
    end type

    interface
        function new_c() bind(c, name='vtkCellDataToPointData_New') result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name='vtkCellDataToPointData_SetInputData')
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine pass_cell_data_on_c(p) bind(c, name='vtkCellDataToPointData_PassCellDataOn')
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine update_c(p) bind(c, name='vtkCellDataToPointData_Update')
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name='vtkCellDataToPointData_GetOutput') result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
    end interface
contains
    subroutine filter_new(this)
        class(vtkCellDataToPointData), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input_data(this, data)
        class(vtkCellDataToPointData), intent(inout) :: this
        type(vtkUnstructuredGrid), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_pass_cell_data_on(this)
        class(vtkCellDataToPointData), intent(inout) :: this

        if (c_associated(this%GetInternalHandle())) then
            call pass_cell_data_on_c(this%GetInternalHandle())
        end if
    end subroutine

    subroutine filter_update(this)
        class(vtkCellDataToPointData), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine filter_get_output(this, data)
        class(vtkCellDataToPointData), intent(in) :: this
        type(vtkUnstructuredGrid), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine
end module
