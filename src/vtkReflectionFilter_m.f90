module vtkReflectionFilter_m
    use iso_c_binding, only: c_ptr, c_int, c_double, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtk_precision_m, only: rp, ip
    implicit none
    private
    public :: vtkReflectionFilter
    integer(ip), parameter, public :: USE_X_MIN = 0_ip
    integer(ip), parameter, public :: USE_Y_MIN = 1_ip
    integer(ip), parameter, public :: USE_Z_MIN = 2_ip
    integer(ip), parameter, public :: USE_X_MAX = 3_ip
    integer(ip), parameter, public :: USE_Y_MAX = 4_ip
    integer(ip), parameter, public :: USE_Z_MAX = 5_ip
    integer(ip), parameter, public :: USE_X = 6_ip
    integer(ip), parameter, public :: USE_Y = 7_ip
    integer(ip), parameter, public :: USE_Z = 8_ip

    type, extends(vtkObjectHandle) :: vtkReflectionFilter
    contains
        procedure :: New => ref_New
        procedure :: SetInputData => ref_SetInputData
        procedure :: Update => ref_Update
        procedure :: GetOutput => ref_GetOutput
        procedure :: SetPlane => ref_SetPlane
        procedure :: GetPlane => ref_GetPlane
        procedure :: SetCenter => ref_SetCenter
        procedure :: GetCenter => ref_GetCenter
        procedure :: SetCopyInput => ref_SetCopyInput
        procedure :: GetCopyInput => ref_GetCopyInput
        procedure :: SetFlipAllInputArrays => ref_SetFlipAllInputArrays
        procedure :: GetFlipAllInputArrays => ref_GetFlipAllInputArrays
        procedure :: SetPlaneToX => ref_SetPlaneToX
        procedure :: SetPlaneToY => ref_SetPlaneToY
        procedure :: SetPlaneToZ => ref_SetPlaneToZ
        procedure :: SetPlaneToXMin => ref_SetPlaneToXMin
        procedure :: SetPlaneToYMin => ref_SetPlaneToYMin
        procedure :: SetPlaneToZMin => ref_SetPlaneToZMin
        procedure :: SetPlaneToXMax => ref_SetPlaneToXMax
        procedure :: SetPlaneToYMax => ref_SetPlaneToYMax
        procedure :: SetPlaneToZMax => ref_SetPlaneToZMax
        procedure :: CopyInputOn => ref_CopyInputOn
        procedure :: CopyInputOff => ref_CopyInputOff
        procedure :: FlipAllInputArraysOn => ref_FlipAllInputArraysOn
        procedure :: FlipAllInputArraysOff => ref_FlipAllInputArraysOff
    end type

    interface
        function c_New() bind(c, name="vtkReflectionFilter_New") result(r)
            import c_ptr
            type(c_ptr) :: r
        end function

        subroutine c_SetInputData(p,d) bind(c, name="vtkReflectionFilter_SetInputData")
            import c_ptr
            type(c_ptr), value :: p, d
        end subroutine

        subroutine c_Update(p) bind(c, name="vtkReflectionFilter_Update")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine

        function c_GetOutput(p) bind(c, name="vtkReflectionFilter_GetOutput") result(r)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: r
        end function

        subroutine c_SetPlane(p,v) bind(c, name="vtkReflectionFilter_SetPlane")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine

        function c_GetPlane(p) bind(c, name="vtkReflectionFilter_GetPlane") result(r)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: r
        end function

        subroutine c_SetCenter(p,v) bind(c, name="vtkReflectionFilter_SetCenter")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        function c_GetCenter(p) bind(c, name="vtkReflectionFilter_GetCenter") result(r)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: r
        end function

        subroutine c_SetCopyInput(p,v) bind(c, name="vtkReflectionFilter_SetCopyInput")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine

        function c_GetCopyInput(p) bind(c, name="vtkReflectionFilter_GetCopyInput") result(r)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: r
        end function

        subroutine c_SetFlipAllInputArrays(p,v) bind(c, name="vtkReflectionFilter_SetFlipAllInputArrays")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine

        function c_GetFlipAllInputArrays(p) bind(c, name="vtkReflectionFilter_GetFlipAllInputArrays") result(r)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: r
        end function

    end interface

contains

    subroutine ref_New(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%AdoptInternalHandle(c_New())
    end subroutine

    subroutine ref_SetInputData(this, d)
        class(vtkReflectionFilter), intent(inout) :: this
        type(vtkUnstructuredGrid), intent(in) :: d

        if (c_associated(this%GetInternalHandle())) &
            call c_SetInputData(this%GetInternalHandle(), d%GetInternalHandle())
    end subroutine

    subroutine ref_Update(this)
        class(vtkReflectionFilter), intent(inout) :: this

        if (c_associated(this%GetInternalHandle())) call c_Update(this%GetInternalHandle())
    end subroutine

    subroutine ref_GetOutput(this, out)
        class(vtkReflectionFilter), intent(in) :: this
        type(vtkUnstructuredGrid), intent(inout) :: out

        call out%Delete()
        if (c_associated(this%GetInternalHandle())) &
            call out%AdoptInternalHandle(c_GetOutput(this%GetInternalHandle()))
    end subroutine

    subroutine ref_SetPlane(this, v)
        class(vtkReflectionFilter), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call c_SetPlane(this%GetInternalHandle(), int(v,c_int))
    end subroutine

    function ref_GetPlane(this) result(v)
        class(vtkReflectionFilter), intent(in) :: this
        integer(ip) :: v

        v = 0
        if (c_associated(this%GetInternalHandle())) v = int(c_GetPlane(this%GetInternalHandle()),ip)
    end function

    subroutine ref_SetCenter(this, v)
        class(vtkReflectionFilter), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call c_SetCenter(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    function ref_GetCenter(this) result(v)
        class(vtkReflectionFilter), intent(in) :: this
        real(rp) :: v

        v = 0
        if (c_associated(this%GetInternalHandle())) v = real(c_GetCenter(this%GetInternalHandle()),rp)
    end function

    subroutine ref_SetCopyInput(this, v)
        class(vtkReflectionFilter), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call c_SetCopyInput(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
    end subroutine

    function ref_GetCopyInput(this) result(v)
        class(vtkReflectionFilter), intent(in) :: this
        logical :: v

        v = .false.
        if (c_associated(this%GetInternalHandle())) v = c_GetCopyInput(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine ref_SetFlipAllInputArrays(this, v)
        class(vtkReflectionFilter), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call c_SetFlipAllInputArrays(this%GetInternalHandle(), merge(1_c_int, 0_c_int, v))
    end subroutine

    function ref_GetFlipAllInputArrays(this) result(v)
        class(vtkReflectionFilter), intent(in) :: this
        logical :: v

        v = .false.
        if (c_associated(this%GetInternalHandle())) v = c_GetFlipAllInputArrays(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine ref_SetPlaneToX(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_X)
    end subroutine

    subroutine ref_SetPlaneToY(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_Y)
    end subroutine

    subroutine ref_SetPlaneToZ(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_Z)
    end subroutine

    subroutine ref_SetPlaneToXMin(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_X_MIN)
    end subroutine

    subroutine ref_SetPlaneToYMin(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_Y_MIN)
    end subroutine

    subroutine ref_SetPlaneToZMin(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_Z_MIN)
    end subroutine

    subroutine ref_SetPlaneToXMax(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_X_MAX)
    end subroutine

    subroutine ref_SetPlaneToYMax(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_Y_MAX)
    end subroutine

    subroutine ref_SetPlaneToZMax(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetPlane(USE_Z_MAX)
    end subroutine

    subroutine ref_CopyInputOn(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetCopyInput(.true.)
    end subroutine

    subroutine ref_CopyInputOff(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetCopyInput(.false.)
    end subroutine

    subroutine ref_FlipAllInputArraysOn(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetFlipAllInputArrays(.true.)
    end subroutine

    subroutine ref_FlipAllInputArraysOff(this)
        class(vtkReflectionFilter), intent(inout) :: this

        call this%SetFlipAllInputArrays(.false.)
    end subroutine
end module
