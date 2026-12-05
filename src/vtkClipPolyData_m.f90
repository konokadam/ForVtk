module vtkClipPolyData_m
    use iso_c_binding, only: c_ptr, c_int, c_double, c_associated, c_char, c_null_char
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkPolyData_m, only: vtkPolyData
    use vtk_precision_m, only: rp, ip
    implicit none
    private
    public :: vtkClipPolyData
    type, extends(vtkObjectHandle) :: vtkClipPolyData
    contains
        procedure :: New => clip_new
        procedure :: SetClipFunction => clip_function
        procedure :: SetInputData => clip_input
        procedure :: SetInputArrayToProcess => clip_set_input_array_to_process
        procedure :: Update => clip_update
        procedure :: GetOutput => clip_output
        procedure :: SetValue => set_Value
        procedure :: GetValue => get_Value
        procedure :: SetInsideOut => set_inside
        procedure :: GetInsideOut => get_inside
        procedure :: InsideOutOn => inside_on
        procedure :: InsideOutOff => inside_off
        procedure :: SetGenerateClipScalars => set_scalars
        procedure :: GetGenerateClipScalars => get_scalars
        procedure :: GenerateClipScalarsOn => scalars_on
        procedure :: GenerateClipScalarsOff => scalars_off
        procedure :: SetGenerateClippedOutput => set_clipped
        procedure :: GetGenerateClippedOutput => get_clipped
        procedure :: GenerateClippedOutputOn => clipped_on
        procedure :: GenerateClippedOutputOff => clipped_off
        procedure :: GetClippedOutput => clip_other_output
        procedure :: SetOutputPointsPrecision => set_outputpointsprecision
        procedure :: GetOutputPointsPrecision => get_outputpointsprecision
    end type
    interface
        subroutine function_c(p,f) bind(c,name="vtkClipPolyData_SetClipFunction")
            import c_ptr
            type(c_ptr), value :: p,f
        end subroutine

        function new_c() bind(c,name="vtkClipPolyData_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p,d) bind(c,name="vtkClipPolyData_SetInputData")
            import c_ptr
            type(c_ptr), value :: p,d
        end subroutine

        subroutine set_input_array_to_process_c(p, array_index, port, connection, association, name) &
                bind(c, name="vtkClipPolyData_SetInputArrayToProcess")
            import c_ptr, c_int, c_char
            type(c_ptr), value :: p
            integer(c_int), value :: array_index, port, connection, association
            character(kind=c_char), intent(in) :: name(*)
        end subroutine
        subroutine update_c(p) bind(c,name="vtkClipPolyData_Update")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c,name="vtkClipPolyData_GetOutput") result(out)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: out
        end function
        subroutine set_Value_c(p,v) bind(c,name="vtkClipPolyData_SetValue")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        function get_Value_c(p) bind(c,name="vtkClipPolyData_GetValue") result(v)
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end function
        subroutine set_inside_c(p,v) bind(c,name="vtkClipPolyData_SetInsideOut")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_inside_c(p) bind(c,name="vtkClipPolyData_GetInsideOut") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_scalars_c(p,v) bind(c,name="vtkClipPolyData_SetGenerateClipScalars")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_scalars_c(p) bind(c,name="vtkClipPolyData_GetGenerateClipScalars") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine set_clipped_c(p,v) bind(c,name="vtkClipPolyData_SetGenerateClippedOutput")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_clipped_c(p) bind(c,name="vtkClipPolyData_GetGenerateClippedOutput") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        function other_output_c(p) bind(c,name="vtkClipPolyData_GetClippedOutput") result(out)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: out
        end function
        subroutine set_outputpointsprecision_c(p,v) &
                bind(c,name="vtkClipPolyData_SetOutputPointsPrecision")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function get_outputpointsprecision_c(p) &
                bind(c,name="vtkClipPolyData_GetOutputPointsPrecision") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
    end interface
contains
    subroutine clip_function(this,f)
        class(vtkClipPolyData), intent(inout) :: this
        class(vtkImplicitFunction), intent(in) :: f

        if (c_associated(this%GetInternalHandle())) &
            call function_c(this%GetInternalHandle(), f%GetInternalHandle())
    end subroutine

    subroutine clip_new(this)
        class(vtkClipPolyData), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine
    subroutine clip_input(this,d)
        class(vtkClipPolyData), intent(inout) :: this
        type(vtkPolyData), intent(in) :: d
        if(c_associated(this%GetInternalHandle())) call input_c(this%GetInternalHandle(),d%GetInternalHandle())
    end subroutine

    ! Native VTK method: vtkAlgorithm::SetInputArrayToProcess.
    ! The association argument uses vtkDataObject FIELD_ASSOCIATION_* values.
    subroutine clip_set_input_array_to_process(this, array_index, port, connection, association, name)
        class(vtkClipPolyData), intent(inout) :: this
        integer(ip), intent(in) :: array_index, port, connection, association
        character(len=*), intent(in) :: name

        if (.not. c_associated(this%GetInternalHandle())) return
        if (len_trim(name) == 0) return

        call set_input_array_to_process_c(this%GetInternalHandle(), int(array_index, c_int), &
            int(port, c_int), int(connection, c_int), int(association, c_int), &
            trim(name) // c_null_char)
    end subroutine

    subroutine clip_update(this)
        class(vtkClipPolyData), intent(inout) :: this
        if(c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine
    subroutine clip_output(this,out)
        class(vtkClipPolyData), intent(in) :: this
        type(vtkPolyData), intent(inout) :: out
        call out%Delete()
        if(c_associated(this%GetInternalHandle())) call out%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine
    subroutine set_Value(this,v)
        class(vtkClipPolyData), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) call set_Value_c(this%GetInternalHandle(), real(v,c_double))
    end subroutine

    function get_Value(this) result(v)
        class(vtkClipPolyData), intent(in) :: this
        real(rp) :: v
        v = 0
        if (c_associated(this%GetInternalHandle())) v = real(get_Value_c(this%GetInternalHandle()),rp)
    end function
    subroutine set_inside(this,v)
        class(vtkClipPolyData), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) then
            call set_inside_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
        end if
    end subroutine

    function get_inside(this) result(v)
        class(vtkClipPolyData), intent(in) :: this
        logical :: v

        v = .false.
        if (c_associated(this%GetInternalHandle())) v = get_inside_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine inside_on(this)
        class(vtkClipPolyData), intent(inout) :: this
        call this%SetInsideOut(.true.)
    end subroutine

    subroutine inside_off(this)
        class(vtkClipPolyData), intent(inout) :: this
        call this%SetInsideOut(.false.)
    end subroutine
    subroutine set_scalars(this,v)
        class(vtkClipPolyData), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_scalars_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
    end subroutine

    function get_scalars(this) result(v)
        class(vtkClipPolyData), intent(in) :: this
        logical :: v

        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_scalars_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine scalars_on(this)
        class(vtkClipPolyData), intent(inout) :: this
        call this%SetGenerateClipScalars(.true.)
    end subroutine

    subroutine scalars_off(this)
        class(vtkClipPolyData), intent(inout) :: this
        call this%SetGenerateClipScalars(.false.)
    end subroutine

    subroutine set_clipped(this,v)
        class(vtkClipPolyData), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_clipped_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
    end subroutine

    function get_clipped(this) result(v)
        class(vtkClipPolyData), intent(in) :: this
        logical :: v

        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = get_clipped_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine clipped_on(this)
        class(vtkClipPolyData), intent(inout) :: this
        call this%SetGenerateClippedOutput(.true.)
    end subroutine

    subroutine clipped_off(this)
        class(vtkClipPolyData), intent(inout) :: this
        call this%SetGenerateClippedOutput(.false.)
    end subroutine

    subroutine clip_other_output(this,out)
        class(vtkClipPolyData), intent(in) :: this
        type(vtkPolyData), intent(inout) :: out

        call out%Delete()
        if (c_associated(this%GetInternalHandle())) &
            call out%AdoptInternalHandle(other_output_c(this%GetInternalHandle()))
    end subroutine
    subroutine set_outputpointsprecision(this,v)
        class(vtkClipPolyData), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_outputpointsprecision_c(this%GetInternalHandle(), int(v,c_int))
    end subroutine

    function get_outputpointsprecision(this) result(v)
        class(vtkClipPolyData), intent(in) :: this
        integer(ip) :: v

        v = 0_ip
        if (c_associated(this%GetInternalHandle())) &
            v = int(get_outputpointsprecision_c(this%GetInternalHandle()),ip)
    end function

end module
