module vtkPolyDataNormals_m
    use iso_c_binding, only: c_ptr, c_associated, c_int, c_double
    use vtk_precision_m, only: rp
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkPolyData_m, only: vtkPolyData
    implicit none
    private
    public :: vtkPolyDataNormals

    type, extends(vtkObjectHandle) :: vtkPolyDataNormals
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input
        procedure :: Update => filter_update
        procedure :: GetOutput => filter_get_output
        procedure :: SetComputePointNormals => set_point_normals
        procedure :: SetComputeCellNormals => set_cell_normals
        procedure :: SetSplitting => set_splitting
        procedure :: SetFeatureAngle => set_feature_angle
        procedure :: GetFeatureAngle => get_feature_angle
        procedure :: SetFlipNormals => set_flip
        procedure :: GetFlipNormals => get_flip
        procedure :: FlipNormalsOn => flip_on
        procedure :: FlipNormalsOff => flip_off
        procedure :: SetAutoOrientNormals => set_orient
        procedure :: GetAutoOrientNormals => get_orient
        procedure :: AutoOrientNormalsOn => orient_on
        procedure :: AutoOrientNormalsOff => orient_off
        procedure :: SetConsistency => set_consistency
        procedure :: GetConsistency => get_consistency
        procedure :: ConsistencyOn => consistency_on
        procedure :: ConsistencyOff => consistency_off
        procedure :: SetNonManifoldTraversal => set_traversal
        procedure :: GetNonManifoldTraversal => get_traversal
        procedure :: NonManifoldTraversalOn => traversal_on
        procedure :: NonManifoldTraversalOff => traversal_off
    end type

    interface
        function new_c() bind(c, name="vtkPolyDataNormals_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkPolyDataNormals_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkPolyDataNormals_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkPolyDataNormals_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
        subroutine point_normals_c(p, enabled) bind(c, name="vtkPolyDataNormals_SetComputePointNormals")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        subroutine cell_normals_c(p, enabled) bind(c, name="vtkPolyDataNormals_SetComputeCellNormals")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        subroutine splitting_c(p, enabled) bind(c, name="vtkPolyDataNormals_SetSplitting")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        subroutine set_angle_c(p, value) bind(c, name="vtkPolyDataNormals_SetFeatureAngle")
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: value
        end subroutine
        function get_angle_c(p) bind(c, name="vtkPolyDataNormals_GetFeatureAngle") result(angle)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: angle
        end function
        subroutine set_flip_c(p, enabled) bind(c, name="vtkPolyDataNormals_SetFlipNormals")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_flip_c(p) bind(c, name="vtkPolyDataNormals_GetFlipNormals") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine flip_on_c(p) bind(c, name="vtkPolyDataNormals_FlipNormalsOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine flip_off_c(p) bind(c, name="vtkPolyDataNormals_FlipNormalsOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_orient_c(p, enabled) bind(c, name="vtkPolyDataNormals_SetAutoOrientNormals")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_orient_c(p) bind(c, name="vtkPolyDataNormals_GetAutoOrientNormals") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine orient_on_c(p) bind(c, name="vtkPolyDataNormals_AutoOrientNormalsOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine orient_off_c(p) bind(c, name="vtkPolyDataNormals_AutoOrientNormalsOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_consistency_c(p, enabled) bind(c, name="vtkPolyDataNormals_SetConsistency")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_consistency_c(p) bind(c, name="vtkPolyDataNormals_GetConsistency") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine consistency_on_c(p) bind(c, name="vtkPolyDataNormals_ConsistencyOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine consistency_off_c(p) bind(c, name="vtkPolyDataNormals_ConsistencyOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_traversal_c(p, enabled) bind(c, name="vtkPolyDataNormals_SetNonManifoldTraversal")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_traversal_c(p) bind(c, name="vtkPolyDataNormals_GetNonManifoldTraversal") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine traversal_on_c(p) bind(c, name="vtkPolyDataNormals_NonManifoldTraversalOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine traversal_off_c(p) bind(c, name="vtkPolyDataNormals_NonManifoldTraversalOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
    end interface
contains
    subroutine filter_new(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input(this, data)
        class(vtkPolyDataNormals), intent(inout) :: this
        type(vtkPolyData), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_update(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine filter_get_output(this, data)
        class(vtkPolyDataNormals), intent(in) :: this
        type(vtkPolyData), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine

    subroutine set_point_normals(this, enabled)
        class(vtkPolyDataNormals), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call point_normals_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    subroutine set_cell_normals(this, enabled)
        class(vtkPolyDataNormals), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call cell_normals_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    subroutine set_splitting(this, enabled)
        class(vtkPolyDataNormals), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call splitting_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    subroutine set_feature_angle(this, angle)
        class(vtkPolyDataNormals), intent(inout) :: this
        real(rp), intent(in) :: angle
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_angle_c(this%GetInternalHandle(), real(angle, c_double))
    end subroutine

    function get_feature_angle(this) result(angle)
        class(vtkPolyDataNormals), intent(in) :: this
        real(rp) :: angle
        angle = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        angle = real(get_angle_c(this%GetInternalHandle()), rp)
    end function

    subroutine set_flip(this, enabled)
        class(vtkPolyDataNormals), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_flip_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_flip(this) result(enabled)
        class(vtkPolyDataNormals), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_flip_c(this%GetInternalHandle()) /= 0
    end function

    subroutine flip_on(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call flip_on_c(this%GetInternalHandle())
    end subroutine

    subroutine flip_off(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call flip_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_orient(this, enabled)
        class(vtkPolyDataNormals), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_orient_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_orient(this) result(enabled)
        class(vtkPolyDataNormals), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_orient_c(this%GetInternalHandle()) /= 0
    end function

    subroutine orient_on(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call orient_on_c(this%GetInternalHandle())
    end subroutine

    subroutine orient_off(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call orient_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_consistency(this, enabled)
        class(vtkPolyDataNormals), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_consistency_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_consistency(this) result(enabled)
        class(vtkPolyDataNormals), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_consistency_c(this%GetInternalHandle()) /= 0
    end function

    subroutine consistency_on(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call consistency_on_c(this%GetInternalHandle())
    end subroutine

    subroutine consistency_off(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call consistency_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_traversal(this, enabled)
        class(vtkPolyDataNormals), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_traversal_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_traversal(this) result(enabled)
        class(vtkPolyDataNormals), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_traversal_c(this%GetInternalHandle()) /= 0
    end function

    subroutine traversal_on(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call traversal_on_c(this%GetInternalHandle())
    end subroutine

    subroutine traversal_off(this)
        class(vtkPolyDataNormals), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call traversal_off_c(this%GetInternalHandle())
    end subroutine
end module
