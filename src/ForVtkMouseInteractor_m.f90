module ForVtkMouseInteractor_m
    use iso_c_binding, only: c_int, c_ptr, c_int64_t, c_funptr, c_funloc, c_null_ptr
    use vtk_precision_m, only: ip, id
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    implicit none
    private
    public :: ForVtkMouseInteractor

    ! ForVtk helper. The observer consumes left presses until removed.
    type, extends(vtkRenderWindowInteractor) :: ForVtkMouseInteractor
    contains
        procedure :: ForVtkAddLeftButtonPressObserver => add_left
        procedure :: ForVtkInvokeLeftButtonPressEvent => invoke_left
    end type

    abstract interface
        subroutine handler(x,y,ctx) bind(c)
            import c_int,c_ptr
            integer(c_int), value :: x,y
            type(c_ptr), value :: ctx
        end subroutine
    end interface
    interface
        function add_c(p,cb,ctx) bind(c,name="fv_pick_add_left") result(tag)
            import c_ptr,c_funptr,c_int64_t
            type(c_ptr), value :: p,ctx
            type(c_funptr), value :: cb
            integer(c_int64_t) :: tag
        end function
        subroutine invoke_c(p,x,y) bind(c,name="fv_pick_invoke_left")
            import c_int,c_ptr
            type(c_ptr), value :: p
            integer(c_int), value :: x,y
        end subroutine
    end interface
contains
    function add_left(this,cb,context) result(tag)
        class(ForVtkMouseInteractor), intent(inout) :: this
        procedure(handler) :: cb
        type(c_ptr), optional, intent(in) :: context
        type(c_ptr) :: ctx
        integer(id) :: tag
        ctx = c_null_ptr
        if (present(context)) ctx = context
        tag = int(add_c(this%GetInternalHandle(),c_funloc(cb),ctx),id)
    end function

    subroutine invoke_left(this,x,y)
        class(ForVtkMouseInteractor), intent(inout) :: this
        integer(ip), intent(in) :: x,y
        call invoke_c(this%GetInternalHandle(),int(x,c_int),int(y,c_int))
    end subroutine
end module
