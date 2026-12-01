module vtkRenderer_m
    use iso_c_binding, only: c_double, c_ptr, c_int, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkActor_m, only: vtkActor
    use vtkScalarBarActor_m, only: vtkScalarBarActor
    implicit none
    private
    public :: vtkRenderer
    type, extends(vtkObjectHandle) :: vtkRenderer
    contains
        procedure :: SetBackground => rc3b7_background
        procedure :: New => make
        procedure :: AddActor2D => add_bar
        procedure :: AddActor => add
        procedure :: ResetCamera => reset_camera
        procedure :: ForVtkGetActorCount => count
    end type
    interface
        function make_c() bind(c,name='fv_renderer_new') result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine add_c(r,a) bind(c,name='fv_renderer_add_actor')
            import c_ptr
            type(c_ptr), value :: r,a
        end subroutine
        function count_c(r) bind(c,name='fv_renderer_actor_count') result(n)
            import c_ptr,c_int
            type(c_ptr), value :: r
            integer(c_int) :: n
        end function
        subroutine reset_camera_c(r) bind(c,name='fv_renderer_reset_camera')
            import c_ptr
            type(c_ptr), value :: r
        end subroutine
        subroutine rc3b7_background_c(r,x,y,z) bind(c,name='fv_rc3b7_renderer_background')
            import c_ptr,c_double
            type(c_ptr), value :: r
            real(c_double), value :: x,y,z
        end subroutine
        subroutine add_bar_c(r,b) bind(c,name='fv_c2_renderer_bar')
            import c_ptr
            type(c_ptr),value :: r,b
        end subroutine
    end interface
contains
    subroutine make(this)
        class(vtkRenderer), intent(inout) :: this
        call this%AdoptInternalHandle(make_c())
    end subroutine
    subroutine add(this, actor)
        class(vtkRenderer), intent(inout) :: this
        type(vtkActor), intent(in) :: actor
        if (c_associated(this%GetInternalHandle()) .and. c_associated(actor%GetInternalHandle())) &
            call add_c(this%GetInternalHandle(), actor%GetInternalHandle())
    end subroutine
    integer function count(this)
        class(vtkRenderer), intent(in) :: this
        count = -1
        if (c_associated(this%GetInternalHandle())) count = count_c(this%GetInternalHandle())
    end function
    subroutine reset_camera(this)
        class(vtkRenderer), intent(inout) :: this
        if (c_associated(this%GetInternalHandle())) call reset_camera_c(this%GetInternalHandle())
    end subroutine
    subroutine rc3b7_background(this,r,g,b)
        class(vtkRenderer), intent(inout) :: this
        real(c_double), intent(in) :: r,g,b
        if (c_associated(this%GetInternalHandle())) call rc3b7_background_c(this%GetInternalHandle(),r,g,b)
    end subroutine
    subroutine add_bar(this,bar)
        class(vtkRenderer),intent(inout) :: this
        type(vtkScalarBarActor),intent(in) :: bar
        if(c_associated(this%GetInternalHandle())) call add_bar_c(this%GetInternalHandle(),bar%GetInternalHandle())
    end subroutine
end module
