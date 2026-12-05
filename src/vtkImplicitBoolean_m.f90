module vtkImplicitBoolean_m
    use iso_c_binding, only: c_ptr, c_associated, c_int
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtk_precision_m, only: ip
    implicit none
    private
    public :: vtkImplicitBoolean
    integer(ip), parameter, public :: VTK_UNION = 0_ip
    integer(ip), parameter, public :: VTK_INTERSECTION = 1_ip
    integer(ip), parameter, public :: VTK_DIFFERENCE = 2_ip
    integer(ip), parameter, public :: VTK_UNION_OF_MAGNITUDES = 3_ip

    type, extends(vtkImplicitFunction) :: vtkImplicitBoolean
    contains
        procedure :: New => make
        procedure :: AddFunction => addfunction_f
        procedure :: RemoveFunction => removefunction_f
        procedure :: SetOperationType => setoperationtype_f
        procedure :: GetOperationType => getoperationtype_f
        procedure :: SetOperationTypeToUnion => setoperationtypetounion_f
        procedure :: SetOperationTypeToIntersection => setoperationtypetointersection_f
        procedure :: SetOperationTypeToDifference => setoperationtypetodifference_f
        procedure :: SetOperationTypeToUnionOfMagnitudes => setoperationtypetounionofmagnitudes_f
    end type

    interface
        function new_c() bind(c, name="vtkImplicitBoolean_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function

        subroutine addfunction_c(p,v) bind(c, name="vtkImplicitBoolean_AddFunction")
            import c_ptr, c_int
            type(c_ptr), value :: p
            type(c_ptr), value :: v
        end subroutine

        subroutine removefunction_c(p,v) bind(c, name="vtkImplicitBoolean_RemoveFunction")
            import c_ptr, c_int
            type(c_ptr), value :: p
            type(c_ptr), value :: v
        end subroutine

        subroutine setoperationtype_c(p,v) bind(c, name="vtkImplicitBoolean_SetOperationType")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine

        subroutine getoperationtype_c(p,v) bind(c, name="vtkImplicitBoolean_GetOperationType")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
    end interface
contains
    subroutine make(this)
        class(vtkImplicitBoolean), intent(inout) :: this

        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine addfunction_f(this, v)
        class(vtkImplicitBoolean), intent(inout) :: this
        class(vtkImplicitFunction), intent(in) :: v

        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(v%GetInternalHandle())) return
        if (c_associated(this%GetInternalHandle(), v%GetInternalHandle())) return
        call addfunction_c(this%GetInternalHandle(), v%GetInternalHandle())
    end subroutine

    subroutine removefunction_f(this, v)
        class(vtkImplicitBoolean), intent(inout) :: this
        class(vtkImplicitFunction), intent(in) :: v

        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(v%GetInternalHandle())) return
        if (c_associated(this%GetInternalHandle(), v%GetInternalHandle())) return
        call removefunction_c(this%GetInternalHandle(), v%GetInternalHandle())
    end subroutine

    subroutine setoperationtype_f(this, v)
        class(vtkImplicitBoolean), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call setoperationtype_c(this%GetInternalHandle(), int(v,c_int))
    end subroutine

    subroutine getoperationtype_f(this, v)
        class(vtkImplicitBoolean), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0_c_int
        if (c_associated(this%GetInternalHandle())) &
            call getoperationtype_c(this%GetInternalHandle(), tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine setoperationtypetounion_f(this)
        class(vtkImplicitBoolean), intent(inout) :: this

        call this%SetOperationType(0_ip)
    end subroutine

    subroutine setoperationtypetointersection_f(this)
        class(vtkImplicitBoolean), intent(inout) :: this

        call this%SetOperationType(1_ip)
    end subroutine

    subroutine setoperationtypetodifference_f(this)
        class(vtkImplicitBoolean), intent(inout) :: this

        call this%SetOperationType(2_ip)
    end subroutine

    subroutine setoperationtypetounionofmagnitudes_f(this)
        class(vtkImplicitBoolean), intent(inout) :: this

        call this%SetOperationType(3_ip)
    end subroutine
end module
