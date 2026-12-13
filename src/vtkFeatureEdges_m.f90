module vtkFeatureEdges_m
    use iso_c_binding, only: c_ptr, c_associated, c_int, c_double
    use vtk_precision_m, only: rp
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkPolyData_m, only: vtkPolyData
    implicit none
    private
    public :: vtkFeatureEdges

    type, extends(vtkObjectHandle) :: vtkFeatureEdges
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input
        procedure :: Update => filter_update
        procedure :: GetOutput => filter_get_output
        procedure :: SetFeatureAngle => set_feature_angle
        procedure :: GetFeatureAngle => get_feature_angle
        procedure :: SetBoundaryEdges => set_boundary
        procedure :: GetBoundaryEdges => get_boundary
        procedure :: BoundaryEdgesOn => boundary_on
        procedure :: BoundaryEdgesOff => boundary_off
        procedure :: SetFeatureEdges => set_feature
        procedure :: GetFeatureEdges => get_feature
        procedure :: FeatureEdgesOn => feature_on
        procedure :: FeatureEdgesOff => feature_off
        procedure :: SetManifoldEdges => set_manifold
        procedure :: GetManifoldEdges => get_manifold
        procedure :: ManifoldEdgesOn => manifold_on
        procedure :: ManifoldEdgesOff => manifold_off
        procedure :: SetNonManifoldEdges => set_non_manifold
        procedure :: GetNonManifoldEdges => get_non_manifold
        procedure :: NonManifoldEdgesOn => non_manifold_on
        procedure :: NonManifoldEdgesOff => non_manifold_off
        procedure :: SetColoring => set_coloring
        procedure :: GetColoring => get_coloring
        procedure :: ColoringOn => coloring_on
        procedure :: ColoringOff => coloring_off
        procedure :: ExtractAllEdgeTypesOn => all_types_on
        procedure :: ExtractAllEdgeTypesOff => all_types_off
    end type

    interface
        function new_c() bind(c, name="vtkFeatureEdges_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkFeatureEdges_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkFeatureEdges_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkFeatureEdges_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
        subroutine set_angle_c(p, value) bind(c, name="vtkFeatureEdges_SetFeatureAngle")
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: value
        end subroutine
        function get_angle_c(p) bind(c, name="vtkFeatureEdges_GetFeatureAngle") result(angle)
            import :: c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: angle
        end function
        subroutine set_boundary_c(p, enabled) bind(c, name="vtkFeatureEdges_SetBoundaryEdges")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_boundary_c(p) bind(c, name="vtkFeatureEdges_GetBoundaryEdges") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine boundary_on_c(p) bind(c, name="vtkFeatureEdges_BoundaryEdgesOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine boundary_off_c(p) bind(c, name="vtkFeatureEdges_BoundaryEdgesOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_feature_c(p, enabled) bind(c, name="vtkFeatureEdges_SetFeatureEdges")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_feature_c(p) bind(c, name="vtkFeatureEdges_GetFeatureEdges") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine feature_on_c(p) bind(c, name="vtkFeatureEdges_FeatureEdgesOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine feature_off_c(p) bind(c, name="vtkFeatureEdges_FeatureEdgesOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_manifold_c(p, enabled) bind(c, name="vtkFeatureEdges_SetManifoldEdges")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_manifold_c(p) bind(c, name="vtkFeatureEdges_GetManifoldEdges") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine manifold_on_c(p) bind(c, name="vtkFeatureEdges_ManifoldEdgesOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine manifold_off_c(p) bind(c, name="vtkFeatureEdges_ManifoldEdgesOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_non_manifold_c(p, enabled) bind(c, name="vtkFeatureEdges_SetNonManifoldEdges")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_non_manifold_c(p) bind(c, name="vtkFeatureEdges_GetNonManifoldEdges") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine non_manifold_on_c(p) bind(c, name="vtkFeatureEdges_NonManifoldEdgesOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine non_manifold_off_c(p) bind(c, name="vtkFeatureEdges_NonManifoldEdgesOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine set_coloring_c(p, enabled) bind(c, name="vtkFeatureEdges_SetColoring")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_coloring_c(p) bind(c, name="vtkFeatureEdges_GetColoring") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine coloring_on_c(p) bind(c, name="vtkFeatureEdges_ColoringOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine coloring_off_c(p) bind(c, name="vtkFeatureEdges_ColoringOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine all_types_on_c(p) bind(c, name="vtkFeatureEdges_ExtractAllEdgeTypesOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine all_types_off_c(p) bind(c, name="vtkFeatureEdges_ExtractAllEdgeTypesOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
    end interface
contains
    subroutine filter_new(this)
        class(vtkFeatureEdges), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input(this, data)
        class(vtkFeatureEdges), intent(inout) :: this
        type(vtkPolyData), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_update(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine filter_get_output(this, data)
        class(vtkFeatureEdges), intent(in) :: this
        type(vtkPolyData), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine

    subroutine set_feature_angle(this, angle)
        class(vtkFeatureEdges), intent(inout) :: this
        real(rp), intent(in) :: angle
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_angle_c(this%GetInternalHandle(), real(angle, c_double))
    end subroutine

    function get_feature_angle(this) result(angle)
        class(vtkFeatureEdges), intent(in) :: this
        real(rp) :: angle
        angle = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        angle = real(get_angle_c(this%GetInternalHandle()), rp)
    end function

    subroutine set_boundary(this, enabled)
        class(vtkFeatureEdges), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_boundary_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_boundary(this) result(enabled)
        class(vtkFeatureEdges), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_boundary_c(this%GetInternalHandle()) /= 0
    end function

    subroutine boundary_on(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call boundary_on_c(this%GetInternalHandle())
    end subroutine

    subroutine boundary_off(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call boundary_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_feature(this, enabled)
        class(vtkFeatureEdges), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_feature_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_feature(this) result(enabled)
        class(vtkFeatureEdges), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_feature_c(this%GetInternalHandle()) /= 0
    end function

    subroutine feature_on(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call feature_on_c(this%GetInternalHandle())
    end subroutine

    subroutine feature_off(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call feature_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_manifold(this, enabled)
        class(vtkFeatureEdges), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_manifold_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_manifold(this) result(enabled)
        class(vtkFeatureEdges), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_manifold_c(this%GetInternalHandle()) /= 0
    end function

    subroutine manifold_on(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call manifold_on_c(this%GetInternalHandle())
    end subroutine

    subroutine manifold_off(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call manifold_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_non_manifold(this, enabled)
        class(vtkFeatureEdges), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_non_manifold_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_non_manifold(this) result(enabled)
        class(vtkFeatureEdges), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_non_manifold_c(this%GetInternalHandle()) /= 0
    end function

    subroutine non_manifold_on(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call non_manifold_on_c(this%GetInternalHandle())
    end subroutine

    subroutine non_manifold_off(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call non_manifold_off_c(this%GetInternalHandle())
    end subroutine

    subroutine set_coloring(this, enabled)
        class(vtkFeatureEdges), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_coloring_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_coloring(this) result(enabled)
        class(vtkFeatureEdges), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_coloring_c(this%GetInternalHandle()) /= 0
    end function

    subroutine coloring_on(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call coloring_on_c(this%GetInternalHandle())
    end subroutine

    subroutine coloring_off(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call coloring_off_c(this%GetInternalHandle())
    end subroutine

    subroutine all_types_on(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call all_types_on_c(this%GetInternalHandle())
    end subroutine

    subroutine all_types_off(this)
        class(vtkFeatureEdges), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call all_types_off_c(this%GetInternalHandle())
    end subroutine

end module
