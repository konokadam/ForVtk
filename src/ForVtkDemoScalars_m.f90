module ForVtkDemoScalars_m
    use iso_c_binding, only: c_ptr, c_int, c_associated
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    implicit none
    private
    public :: ForVtkPopulateDemoScalars
    interface
        function demo_c(g) bind(c,name='ForVtkDemoScalars_Apply') result(ok)
            import c_ptr,c_int
            type(c_ptr), value :: g
            integer(c_int) :: ok
        end function
    end interface
contains
    logical function ForVtkPopulateDemoScalars(grid)
        type(vtkUnstructuredGrid), intent(in) :: grid
        ForVtkPopulateDemoScalars=.false.
        if(c_associated(grid%GetInternalHandle())) &
            ForVtkPopulateDemoScalars=(demo_c(grid%GetInternalHandle())==1)
    end function
end module
