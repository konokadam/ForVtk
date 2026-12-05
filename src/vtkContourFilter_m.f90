module vtkContourFilter_m
    use iso_c_binding, only: c_ptr, c_int, c_double, c_associated, c_char, c_null_char
    use vtk_precision_m, only: rp, ip
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPolyData_m, only: vtkPolyData
    implicit none
    private
    public :: vtkContourFilter
    type, extends(vtkObjectHandle) :: vtkContourFilter
    contains
        procedure :: New => contour_new
        procedure :: SetInputData => contour_input
        procedure :: SetValue => contour_value
        procedure :: SetInputArrayToProcess => contour_set_input_array_to_process
        procedure :: GetValue => contour_get_value
        procedure :: GetNumberOfContours => contour_count
        procedure :: GenerateValues => contour_generate
        procedure :: Update => contour_update
        procedure :: GetOutput => contour_output
    end type
    interface
        function new_c() bind(c,name="vtkContourFilter_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p,d) bind(c,name="vtkContourFilter_SetInputData_UnstructuredGrid")
            import c_ptr
            type(c_ptr), value :: p,d
        end subroutine
        subroutine value_c(p,i,v) bind(c,name="vtkContourFilter_SetValue")
            import c_ptr,c_int,c_double
            type(c_ptr), value :: p
            integer(c_int), value :: i
            real(c_double), value :: v
        end subroutine
        function get_value_c(p,i) bind(c,name="vtkContourFilter_GetValue") result(v)
            import c_ptr,c_int,c_double
            type(c_ptr), value :: p
            integer(c_int), value :: i
            real(c_double) :: v
        end function
        function count_c(p) bind(c,name="vtkContourFilter_GetNumberOfContours") result(n)
            import c_ptr,c_int
            type(c_ptr), value :: p
            integer(c_int) :: n
        end function
        subroutine generate_c(p,n,lo,hi) bind(c,name="vtkContourFilter_GenerateValues")
            import c_ptr,c_int,c_double
            type(c_ptr), value :: p
            integer(c_int), value :: n
            real(c_double), value :: lo,hi
        end subroutine
        subroutine set_input_array_to_process_c(p, array_index, port, connection, association, name) &
                bind(c, name="vtkContourFilter_SetInputArrayToProcess")
            import c_ptr, c_int, c_char
            type(c_ptr), value :: p
            integer(c_int), value :: array_index, port, connection, association
            character(kind=c_char), intent(in) :: name(*)
        end subroutine
        subroutine update_c(p) bind(c,name="vtkContourFilter_Update")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c,name="vtkContourFilter_GetOutput") result(out)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: out
        end function
    end interface
contains
    subroutine contour_new(this)
        class(vtkContourFilter), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine
    subroutine contour_input(this,d)
        class(vtkContourFilter), intent(inout) :: this
        type(vtkUnstructuredGrid), intent(in) :: d
        if(c_associated(this%GetInternalHandle())) call input_c(this%GetInternalHandle(),d%GetInternalHandle())
    end subroutine
    subroutine contour_value(this,i,v)
        class(vtkContourFilter), intent(inout) :: this
        integer(ip), intent(in) :: i
        real(rp), intent(in) :: v
        if(c_associated(this%GetInternalHandle())) call value_c(this%GetInternalHandle(),int(i,c_int),real(v,c_double))
    end subroutine
    function contour_get_value(this,i) result(v)
        class(vtkContourFilter), intent(in) :: this
        integer(ip), intent(in) :: i
        real(rp) :: v
        v=0.0_rp
        if(c_associated(this%GetInternalHandle())) v=real(get_value_c(this%GetInternalHandle(),int(i,c_int)),rp)
    end function
    function contour_count(this) result(n)
        class(vtkContourFilter), intent(in) :: this
        integer(ip) :: n
        n=0
        if(c_associated(this%GetInternalHandle())) n=int(count_c(this%GetInternalHandle()), ip)
    end function
    subroutine contour_generate(this,n,lo,hi)
        class(vtkContourFilter), intent(inout) :: this
        integer(ip), intent(in) :: n
        real(rp), intent(in) :: lo,hi
        if(c_associated(this%GetInternalHandle())) &
            call generate_c(this%GetInternalHandle(),int(n,c_int),real(lo,c_double),real(hi,c_double))
    end subroutine
    ! Native VTK method: vtkAlgorithm::SetInputArrayToProcess.
    ! The association argument uses vtkDataObject FIELD_ASSOCIATION_* values.
    subroutine contour_set_input_array_to_process(this, array_index, port, connection, association, name)
        class(vtkContourFilter), intent(inout) :: this
        integer(ip), intent(in) :: array_index, port, connection, association
        character(len=*), intent(in) :: name

        if (.not. c_associated(this%GetInternalHandle())) return
        if (len_trim(name) == 0) return

        call set_input_array_to_process_c(this%GetInternalHandle(), int(array_index, c_int), &
            int(port, c_int), int(connection, c_int), int(association, c_int), &
            trim(name) // c_null_char)
    end subroutine

    subroutine contour_update(this)
        class(vtkContourFilter), intent(inout) :: this
        if(c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine
    subroutine contour_output(this,out)
        class(vtkContourFilter), intent(in) :: this
        type(vtkPolyData), intent(inout) :: out
        call out%Delete()
        if(c_associated(this%GetInternalHandle())) call out%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine
end module
