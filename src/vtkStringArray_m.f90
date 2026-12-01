module vtkStringArray_m
    use iso_c_binding, only: c_ptr, c_char, c_int, c_long_long, c_associated, c_null_char
    use vtkObjectHandle_m, only: vtkObjectHandle
    implicit none
    private
    public :: vtkStringArray

    type, extends(vtkObjectHandle) :: vtkStringArray
    contains
        procedure :: GetNumberOfComponents => string_components
        procedure :: GetNumberOfValues => string_values
        procedure :: GetValue => string_value
        procedure :: New => string_new
        procedure :: SetName => string_set_name
        procedure :: InsertNextValue => string_insert_next
    end type

    interface
        function c_string_components(p) bind(C, name="fv_bn_string_components") result(n)
            import :: c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: n
        end function
        function c_string_values(p) bind(C, name="fv_bn_string_values") result(n)
            import :: c_ptr, c_long_long
            type(c_ptr), value :: p
            integer(c_long_long) :: n
        end function
        function c_string_value(p, i, buf, cap) bind(C, name="fv_bn_string_value") result(n)
            import :: c_ptr, c_long_long, c_char, c_int
            type(c_ptr), value :: p
            integer(c_long_long), value :: i
            character(c_char), intent(out) :: buf(*)
            integer(c_int), value :: cap
            integer(c_int) :: n
        end function
        function c_string_new() bind(C, name="fv_br_string_new") result(p)
            import :: c_ptr
            type(c_ptr) :: p
        end function
        subroutine c_string_set_name(p, name) bind(C, name="fv_br_string_set_name")
            import :: c_ptr, c_char
            type(c_ptr), value :: p
            character(c_char), intent(in) :: name(*)
        end subroutine
        function c_string_insert_next(p, value) bind(C, name="fv_br_string_insert_next") result(i)
            import :: c_ptr, c_char, c_long_long
            type(c_ptr), value :: p
            character(c_char), intent(in) :: value(*)
            integer(c_long_long) :: i
        end function
    end interface

contains
    subroutine string_new(this)
        class(vtkStringArray), intent(inout) :: this
        call this%AdoptInternalHandle(c_string_new())
    end subroutine

    subroutine string_set_name(this, name)
        class(vtkStringArray), intent(inout) :: this
        character(*), intent(in) :: name
        if (.not. c_associated(this%GetInternalHandle())) return
        call c_string_set_name(this%GetInternalHandle(), trim(name)//c_null_char)
    end subroutine

    function string_insert_next(this, value) result(index)
        class(vtkStringArray), intent(inout) :: this
        character(*), intent(in) :: value
        integer(c_long_long) :: index
        index = -1_c_long_long
        if (.not. c_associated(this%GetInternalHandle())) return
        index = c_string_insert_next(this%GetInternalHandle(), trim(value)//c_null_char)
    end function

    function string_components(this) result(n)
        class(vtkStringArray), intent(in) :: this
        integer :: n
        n = -1
        if (c_associated(this%GetInternalHandle())) &
            n = c_string_components(this%GetInternalHandle())
    end function

    function string_values(this) result(n)
        class(vtkStringArray), intent(in) :: this
        integer(c_long_long) :: n
        n = -1_c_long_long
        if (c_associated(this%GetInternalHandle())) &
            n = c_string_values(this%GetInternalHandle())
    end function

    function string_value(this, index) result(value)
        class(vtkStringArray), intent(in) :: this
        integer(c_long_long), intent(in) :: index
        character(:), allocatable :: value
        character(c_char) :: buffer(4096)
        integer(c_int) :: n
        integer :: j

        value = ''
        if (.not. c_associated(this%GetInternalHandle())) return
        n = c_string_value(this%GetInternalHandle(), index, buffer, size(buffer))
        if (n < 0) error stop 'vtkStringArray GetValue: invalid index, type, or buffer capacity'
        do j = 1, n
            value = value // buffer(j)
        end do
    end function
end module
