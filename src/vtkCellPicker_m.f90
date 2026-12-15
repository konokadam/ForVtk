module vtkCellPicker_m
    use iso_c_binding, only: c_ptr, c_associated, c_int, c_double, c_long_long
    use vtk_precision_m, only: rp, ip, id
    use vtkRenderer_m, only: vtkRenderer
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkActor_m, only: vtkActor
    implicit none
    private
    public :: vtkCellPicker

    type, extends(vtkObjectHandle) :: vtkCellPicker
    contains
        procedure :: New => picker_new
        procedure :: SetTolerance => set_tolerance
        procedure :: Pick => picker_pick
        procedure :: GetCellId => get_id
        procedure :: GetPickPosition => get_position
        procedure :: GetActor => get_actor
        procedure :: GetPCoords => get_pcoords
    end type

    interface
        function new_c() bind(c,name="vtkCellPicker_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine tolerance_c(p,v) bind(c,name="vtkCellPicker_SetTolerance")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function pick_c(p,x,y,z,r) bind(c,name="vtkCellPicker_Pick") result(hit)
            import c_ptr, c_double, c_int
            type(c_ptr), value :: p, r
            real(c_double), value :: x, y, z
            integer(c_int) :: hit
        end function
        function id_c(p) bind(c,name="vtkCellPicker_GetCellId") result(index)
            import c_ptr, c_long_long
            type(c_ptr), value :: p
            integer(c_long_long) :: index
        end function
        subroutine position_c(p,xyz) bind(c,name="vtkCellPicker_GetPickPosition")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: xyz(3)
        end subroutine
        subroutine pcoords_c(p,xyz) bind(c,name="vtkCellPicker_GetPCoords")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: xyz(3)
        end subroutine
        function actor_c(p) bind(c,name="vtkCellPicker_GetActor") result(a)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: a
        end function
    end interface
contains
    subroutine picker_new(this)
        class(vtkCellPicker), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine set_tolerance(this,value)
        class(vtkCellPicker), intent(inout) :: this
        real(rp), intent(in) :: value
        if (c_associated(this%GetInternalHandle())) &
            call tolerance_c(this%GetInternalHandle(),real(value,c_double))
    end subroutine

    function picker_pick(this,x,y,z,renderer) result(hit)
        class(vtkCellPicker), intent(inout) :: this
        real(rp), intent(in) :: x,y,z
        type(vtkRenderer), intent(in) :: renderer
        integer(ip) :: hit

        hit = 0_ip
        if (.not. c_associated(this%GetInternalHandle())) return
        if (.not. c_associated(renderer%GetInternalHandle())) return
        hit = int(pick_c(this%GetInternalHandle(),real(x,c_double),real(y,c_double), &
                         real(z,c_double),renderer%GetInternalHandle()),ip)
    end function

    function get_id(this) result(index)
        class(vtkCellPicker), intent(in) :: this
        integer(id) :: index
        index = int(id_c(this%GetInternalHandle()),id)
    end function

    subroutine get_position(this,xyz)
        class(vtkCellPicker), intent(in) :: this
        real(rp), intent(out) :: xyz(3)
        real(c_double) :: tmp(3)

        xyz = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        call position_c(this%GetInternalHandle(),tmp)
        xyz = real(tmp,rp)
    end subroutine

    subroutine get_pcoords(this,xyz)
        class(vtkCellPicker), intent(in) :: this
        real(rp), intent(out) :: xyz(3)
        real(c_double) :: tmp(3)

        xyz = 0._rp
        if (.not. c_associated(this%GetInternalHandle())) return
        call pcoords_c(this%GetInternalHandle(),tmp)
        xyz = real(tmp,rp)
    end subroutine

    subroutine get_actor(this,actor)
        class(vtkCellPicker), intent(in) :: this
        type(vtkActor), intent(inout) :: actor
        type(c_ptr) :: retained

        retained = actor_c(this%GetInternalHandle())
        call actor%Delete()
        call actor%AdoptInternalHandle(retained)
    end subroutine
end module
