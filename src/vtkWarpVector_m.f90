module vtkWarpVector_m
    use iso_c_binding, only: c_ptr, c_associated, c_int, c_char, c_null_char, c_double
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtk_precision_m, only: ip, rp
    implicit none
    private
    public :: vtkWarpVector

    type, extends(vtkObjectHandle) :: vtkWarpVector
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input
        procedure :: SetInputArrayToProcess => set_input_array
        procedure :: SetScaleFactor => set_scale_factor
        procedure :: Update => filter_update
        procedure :: GetOutput => filter_get_output
    end type

    interface
        function new_c() bind(c, name="vtkWarpVector_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkWarpVector_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkWarpVector_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkWarpVector_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
        subroutine scalars_c(p, idx, port, connection, association, name) bind(c, name="vtkWarpVector_SetInputArrayToProcess")
            import :: c_ptr, c_int, c_char
            type(c_ptr), value :: p
            integer(c_int), value :: idx, port, connection, association
            character(kind=c_char), intent(in) :: name(*)
        end subroutine
        subroutine scale_c(p, scale) bind(c, name="vtkWarpVector_SetScaleFactor")
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: scale
        end subroutine
    end interface
contains
    subroutine filter_new(this)
        class(vtkWarpVector), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input(this, data)
        class(vtkWarpVector), intent(inout) :: this
        type(vtkUnstructuredGrid), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_update(this)
        class(vtkWarpVector), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine filter_get_output(this, data)
        class(vtkWarpVector), intent(in) :: this
        type(vtkUnstructuredGrid), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine
    subroutine set_input_array(this, idx, port, connection, association, name)
        class(vtkWarpVector), intent(inout) :: this
        integer(ip), intent(in) :: idx, port, connection, association
        character(*), intent(in) :: name
        if (c_associated(this%GetInternalHandle())) &
            call scalars_c(this%GetInternalHandle(), int(idx,c_int), int(port,c_int), int(connection,c_int), &
                           int(association,c_int), trim(name)//c_null_char)
    end subroutine

    subroutine set_scale_factor(this, scale)
        class(vtkWarpVector), intent(inout) :: this
        real(rp), intent(in) :: scale
        if (c_associated(this%GetInternalHandle())) call scale_c(this%GetInternalHandle(), real(scale,c_double))
    end subroutine
end module
