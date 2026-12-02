program test_gnu_c_abi
    use iso_c_binding
    implicit none
    interface
        function new_points() bind(C, name="fv_points_new") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        function insert_point(p,x) bind(C, name="fv_points_insert") result(i)
            import c_ptr,c_double,c_long_long
            type(c_ptr), value :: p
            real(c_double), intent(in) :: x(3)
            integer(c_long_long) :: i
        end function
        function get_point(p,i,x) bind(C, name="fv_points_get") result(ok)
            import c_ptr,c_long_long,c_double,c_int
            type(c_ptr), value :: p
            integer(c_long_long), value :: i
            real(c_double), intent(out) :: x(3)
            integer(c_int) :: ok
        end function
        function count_points(p) bind(C, name="fv_points_count") result(n)
            import c_ptr,c_long_long
            type(c_ptr), value :: p
            integer(c_long_long) :: n
        end function
        subroutine delete_object(p) bind(C, name="fv_delete")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
    end interface
    type(c_ptr) :: p
    real(c_double) :: x(3), y(3)
    integer(c_long_long) :: i
    integer(c_int) :: ok

    p = new_points()
    if (.not. c_associated(p)) stop 1
    x = [1.25_c_double, -2.5_c_double, 3.75_c_double]
    i = insert_point(p,x)
    if (i /= 0_c_long_long) stop 2
    i = insert_point(p,2*x)
    if (i /= 1_c_long_long) stop 3
    if (count_points(p) /= 2_c_long_long) stop 4
    ok = get_point(p,i,y)
    if (ok /= 1_c_int) stop 5
    if (any(abs(y-2*x) > 1.e-12_c_double)) stop 6
    ok = get_point(p,2_c_long_long,y)
    if (ok /= 0_c_int) stop 7
    call delete_object(p)
    print '(a)', 'FORVTK_GNU_C_ABI_PASS POINTS=2'
end program
