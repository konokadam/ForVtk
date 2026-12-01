module vtkActor_m
    use iso_c_binding, only: c_ptr, c_int, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkPolyDataMapper_m, only: vtkPolyDataMapper
    use vtkProperty_m, only: vtkProperty
    implicit none
    private
    public :: vtkActor
    type, extends(vtkObjectHandle) :: vtkActor
    contains
        procedure :: New => actor_new
        procedure, private :: actor_mapper_dataset => actor_mapper
        procedure, private :: actor_mapper_poly
        generic :: SetMapper => actor_mapper_dataset, actor_mapper_poly
        procedure :: GetProperty => actor_property
        procedure :: ForVtkHasMapper => actor_has_mapper
    end type
    interface
        function new_c() bind(c, name='fv_actor_new') result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine mapper_c(a, m) bind(c, name='fv_actor_mapper')
            import c_ptr
            type(c_ptr), value :: a, m
        end subroutine
        function has_mapper_c(a) bind(c, name='fv_actor_has_mapper') result(ok)
            import c_ptr, c_int
            type(c_ptr), value :: a
            integer(c_int) :: ok
        end function
        function property_c(a) bind(c, name='fv_actor_property') result(p)
            import c_ptr
            type(c_ptr), value :: a
            type(c_ptr) :: p
        end function
    end interface
contains
    subroutine actor_new(this)
        class(vtkActor), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine
    subroutine actor_mapper(this, mapper)
        class(vtkActor), intent(inout) :: this
        type(vtkDataSetMapper), intent(in) :: mapper
        if (c_associated(this%GetInternalHandle()) .and. c_associated(mapper%GetInternalHandle())) &
            call mapper_c(this%GetInternalHandle(), mapper%GetInternalHandle())
    end subroutine
    ! Native VTK vtkActor::SetMapper overload for vtkPolyDataMapper.
    subroutine actor_mapper_poly(this, mapper)
        class(vtkActor), intent(inout) :: this
        type(vtkPolyDataMapper), intent(in) :: mapper
        if (c_associated(this%GetInternalHandle()) .and. c_associated(mapper%GetInternalHandle())) &
            call mapper_c(this%GetInternalHandle(), mapper%GetInternalHandle())
    end subroutine
    subroutine actor_property(this, property)
        class(vtkActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        call property%Delete()
        if (c_associated(this%GetInternalHandle())) call property%AdoptInternalHandle(property_c(this%GetInternalHandle()))
    end subroutine
    function actor_has_mapper(this) result(ok)
        class(vtkActor), intent(in) :: this
        logical :: ok
        ok = .false.
        if (c_associated(this%GetInternalHandle())) ok = has_mapper_c(this%GetInternalHandle()) /= 0
    end function
end module
