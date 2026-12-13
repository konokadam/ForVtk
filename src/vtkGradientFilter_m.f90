module vtkGradientFilter_m
    use iso_c_binding, only: c_ptr, c_associated, c_int, c_char, c_null_char
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtk_precision_m, only: ip
    implicit none
    private
    public :: vtkGradientFilter

    type, extends(vtkObjectHandle) :: vtkGradientFilter
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input
        procedure :: SetInputScalars => set_input_scalars
        procedure :: SetResultArrayName => set_result_name
        procedure :: SetComputeDivergence => set_compute_divergence
        procedure :: SetComputeVorticity => set_compute_vorticity
        procedure :: SetComputeQCriterion => set_compute_q_criterion
        procedure :: Update => filter_update
        procedure :: GetOutput => filter_get_output
    end type

    interface
        function new_c() bind(c, name="vtkGradientFilter_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkGradientFilter_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkGradientFilter_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkGradientFilter_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
        subroutine scalars_c(p, association, name) bind(c, name="vtkGradientFilter_SetInputScalars")
            import :: c_ptr, c_int, c_char
            type(c_ptr), value :: p
            integer(c_int), value :: association
            character(kind=c_char), intent(in) :: name(*)
        end subroutine
        subroutine name_c(p, name) bind(c, name="vtkGradientFilter_SetResultArrayName")
            import :: c_ptr, c_char
            type(c_ptr), value :: p
            character(kind=c_char), intent(in) :: name(*)
        end subroutine
        subroutine set_compute_divergence_c(p, enabled) bind(C, name="vtkGradientFilter_SetComputeDivergence")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        subroutine set_compute_vorticity_c(p, enabled) bind(C, name="vtkGradientFilter_SetComputeVorticity")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        subroutine set_compute_q_criterion_c(p, enabled) bind(C, name="vtkGradientFilter_SetComputeQCriterion")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
    end interface
contains
    subroutine set_compute_divergence(this, enabled)
        class(vtkGradientFilter), intent(inout) :: this
        logical, intent(in) :: enabled
        call set_compute_divergence_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, enabled))
    end subroutine

    subroutine set_compute_vorticity(this, enabled)
        class(vtkGradientFilter), intent(inout) :: this
        logical, intent(in) :: enabled
        call set_compute_vorticity_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, enabled))
    end subroutine
    subroutine set_compute_q_criterion(this, enabled)
        class(vtkGradientFilter), intent(inout) :: this
        logical, intent(in) :: enabled
        call set_compute_q_criterion_c(this%GetInternalHandle(), merge(1_c_int, 0_c_int, enabled))
    end subroutine

    subroutine filter_new(this)
        class(vtkGradientFilter), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input(this, data)
        class(vtkGradientFilter), intent(inout) :: this
        type(vtkUnstructuredGrid), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_update(this)
        class(vtkGradientFilter), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine filter_get_output(this, data)
        class(vtkGradientFilter), intent(in) :: this
        type(vtkUnstructuredGrid), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine
    subroutine set_input_scalars(this, association, name)
        class(vtkGradientFilter), intent(inout) :: this
        integer(ip), intent(in) :: association
        character(*), intent(in) :: name
        if (c_associated(this%GetInternalHandle())) &
            call scalars_c(this%GetInternalHandle(), int(association,c_int), trim(name)//c_null_char)
    end subroutine

    subroutine set_result_name(this, name)
        class(vtkGradientFilter), intent(inout) :: this
        character(*), intent(in) :: name
        if (c_associated(this%GetInternalHandle())) call name_c(this%GetInternalHandle(), trim(name)//c_null_char)
    end subroutine
end module
