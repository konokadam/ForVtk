module vtkMeshQuality_m
    use iso_c_binding, only: c_ptr, c_associated, c_int
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none
    private
    public :: vtkMeshQuality

    type, extends(vtkObjectHandle) :: vtkMeshQuality
    contains
        procedure :: New => filter_new
        procedure :: SetInputData => filter_set_input
        procedure :: Update => filter_update
        procedure :: GetOutput => filter_get_output
        procedure :: SetSaveCellQuality => set_save_quality
        procedure :: GetSaveCellQuality => get_save_quality
        procedure :: SaveCellQualityOn => save_quality_on
        procedure :: SaveCellQualityOff => save_quality_off
        procedure :: SetTriangleQualityMeasureToArea => triangle_area
        procedure :: SetQuadQualityMeasureToArea => quad_area
        procedure :: SetTriangleQualityMeasureToAspectRatio => triangle_aspect_ratio
        procedure :: SetQuadQualityMeasureToAspectRatio => quad_aspect_ratio
        procedure :: SetTriangleQualityMeasureToEquiangleSkew => triangle_equiangle_skew
        procedure :: SetQuadQualityMeasureToSkew => quad_skew
        procedure :: SetHexQualityMeasureToVolume => hex_volume
        procedure :: SetHexQualityMeasureToScaledJacobian => hex_scaled_jacobian
        procedure :: SetTetQualityMeasureToVolume => tet_volume
        procedure :: SetTetQualityMeasureToScaledJacobian => tet_scaled_jacobian
    end type

    interface
        function new_c() bind(c, name="vtkMeshQuality_New") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p, data) bind(c, name="vtkMeshQuality_SetInputData")
            import :: c_ptr
            type(c_ptr), value :: p, data
        end subroutine
        subroutine update_c(p) bind(c, name="vtkMeshQuality_Update")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkMeshQuality_GetOutput") result(data)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: data
        end function
        subroutine set_save_quality_c(p, enabled) bind(c, name="vtkMeshQuality_SetSaveCellQuality")
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: enabled
        end subroutine
        function get_save_quality_c(p) bind(c, name="vtkMeshQuality_GetSaveCellQuality") result(enabled)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: enabled
        end function
        subroutine save_quality_on_c(p) bind(c, name="vtkMeshQuality_SaveCellQualityOn")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine save_quality_off_c(p) bind(c, name="vtkMeshQuality_SaveCellQualityOff")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine triangle_area_c(p) bind(c, name="vtkMeshQuality_SetTriangleQualityMeasureToArea")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine quad_area_c(p) bind(c, name="vtkMeshQuality_SetQuadQualityMeasureToArea")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine triangle_aspect_ratio_c(p) bind(c, name="vtkMeshQuality_SetTriangleQualityMeasureToAspectRatio")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine quad_aspect_ratio_c(p) bind(c, name="vtkMeshQuality_SetQuadQualityMeasureToAspectRatio")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine triangle_equiangle_skew_c(p) bind(c, name="vtkMeshQuality_SetTriangleQualityMeasureToEquiangleSkew")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine quad_skew_c(p) bind(c, name="vtkMeshQuality_SetQuadQualityMeasureToSkew")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine hex_volume_c(p) bind(c, name="vtkMeshQuality_SetHexQualityMeasureToVolume")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine hex_scaled_jacobian_c(p) bind(c, name="vtkMeshQuality_SetHexQualityMeasureToScaledJacobian")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine tet_volume_c(p) bind(c, name="vtkMeshQuality_SetTetQualityMeasureToVolume")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
        subroutine tet_scaled_jacobian_c(p) bind(c, name="vtkMeshQuality_SetTetQualityMeasureToScaledJacobian")
            import :: c_ptr
            type(c_ptr), value :: p
        end subroutine
    end interface
contains
    subroutine filter_new(this)
        class(vtkMeshQuality), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine filter_set_input(this, data)
        class(vtkMeshQuality), intent(inout) :: this
        type(vtkUnstructuredGrid), intent(in) :: data
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(data%GetInternalHandle())) return
        call input_c(this%GetInternalHandle(), data%GetInternalHandle())
    end subroutine

    subroutine filter_update(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine filter_get_output(this, data)
        class(vtkMeshQuality), intent(in) :: this
        type(vtkUnstructuredGrid), intent(inout) :: data
        call data%Delete()
        if (.not. c_associated(this%GetInternalHandle())) return
        call data%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine

    subroutine set_save_quality(this, enabled)
        class(vtkMeshQuality), intent(inout) :: this
        logical, intent(in) :: enabled
        if (.not. c_associated(this%GetInternalHandle())) return
        call set_save_quality_c(this%GetInternalHandle(), int(merge(1, 0, enabled), c_int))
    end subroutine

    function get_save_quality(this) result(enabled)
        class(vtkMeshQuality), intent(in) :: this
        logical :: enabled
        enabled = .false.
        if (.not. c_associated(this%GetInternalHandle())) return
        enabled = get_save_quality_c(this%GetInternalHandle()) /= 0
    end function

    subroutine save_quality_on(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call save_quality_on_c(this%GetInternalHandle())
    end subroutine

    subroutine save_quality_off(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call save_quality_off_c(this%GetInternalHandle())
    end subroutine

    subroutine triangle_area(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call triangle_area_c(this%GetInternalHandle())
    end subroutine

    subroutine quad_area(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call quad_area_c(this%GetInternalHandle())
    end subroutine

    subroutine triangle_aspect_ratio(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call triangle_aspect_ratio_c(this%GetInternalHandle())
    end subroutine

    subroutine quad_aspect_ratio(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call quad_aspect_ratio_c(this%GetInternalHandle())
    end subroutine

    subroutine triangle_equiangle_skew(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call triangle_equiangle_skew_c(this%GetInternalHandle())
    end subroutine

    subroutine quad_skew(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call quad_skew_c(this%GetInternalHandle())
    end subroutine

    subroutine hex_volume(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call hex_volume_c(this%GetInternalHandle())
    end subroutine

    subroutine hex_scaled_jacobian(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call hex_scaled_jacobian_c(this%GetInternalHandle())
    end subroutine

    subroutine tet_volume(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call tet_volume_c(this%GetInternalHandle())
    end subroutine

    subroutine tet_scaled_jacobian(this)
        class(vtkMeshQuality), intent(inout) :: this
        if (.not. c_associated(this%GetInternalHandle())) return
        call tet_scaled_jacobian_c(this%GetInternalHandle())
    end subroutine

end module vtkMeshQuality_m
