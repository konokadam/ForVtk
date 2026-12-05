module vtkCutter_m
    use iso_c_binding, only: c_ptr, c_int, c_int64_t, c_double, c_associated
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtkImplicitFunction_m, only: vtkImplicitFunction
    use vtk_precision_m, only: rp, ip, id
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPolyData_m, only: vtkPolyData
    use vtkImageData_m, only: vtkImageData
    use vtkRectilinearGrid_m, only: vtkRectilinearGrid
    use vtkStructuredGrid_m, only: vtkStructuredGrid
    use vtkDataSet_m, only: vtkDataSet
    implicit none
    private
    public :: vtkCutter
    integer(ip), parameter, public :: VTK_SORT_BY_VALUE = 0_ip, VTK_SORT_BY_CELL = 1_ip
    integer(ip), parameter, public :: SINGLE_PRECISION = 0_ip, DOUBLE_PRECISION = 1_ip, DEFAULT_PRECISION = 2_ip

    type, extends(vtkObjectHandle) :: vtkCutter
    contains
        procedure :: SetGenerateTriangles => cutter_setgeneratetriangles
        procedure :: GetGenerateTriangles => cutter_getgeneratetriangles
        procedure :: GenerateTrianglesOn => cutter_generatetriangleson
        procedure :: GenerateTrianglesOff => cutter_generatetrianglesoff
        procedure :: SetGenerateCutScalars => cutter_setgeneratecutscalars
        procedure :: GetGenerateCutScalars => cutter_getgeneratecutscalars
        procedure :: GenerateCutScalarsOn => cutter_generatecutscalarson
        procedure :: GenerateCutScalarsOff => cutter_generatecutscalarsoff
        procedure :: SetSortBy => cutter_setsortby
        procedure :: GetSortBy => cutter_getsortby
        procedure :: SetSortByToSortByValue => cutter_setsortbytosortbyvalue
        procedure :: SetSortByToSortByCell => cutter_setsortbytosortbycell
        procedure :: SetOutputPointsPrecision => cutter_setoutputpointsprecision
        procedure :: GetOutputPointsPrecision => cutter_getoutputpointsprecision
        procedure, private :: cutter_generate_range, cutter_generate_limits
        generic :: GenerateValues => cutter_generate_range, cutter_generate_limits
        procedure :: GetValues => cutter_get_values
        procedure :: GetSortByAsString => cutter_sort_string
        procedure :: New => cutter_new
        procedure :: SetCutFunction => cutter_function
        procedure :: SetValue => cutter_set_value
        procedure :: GetValue => cutter_get_value
        procedure :: SetNumberOfContours => cutter_set_count
        procedure :: GetNumberOfContours => cutter_get_count
        procedure :: Update => cutter_update
        procedure :: GetOutput => cutter_output
        procedure, private :: input_0
        procedure, private :: input_1
        procedure, private :: input_2
        procedure, private :: input_3
        procedure, private :: input_4
        procedure, private :: input_5
        generic :: SetInputData => input_0, input_1, input_2, &
                                   input_3, input_4, input_5
    end type

    interface
        function new_c() bind(c, name="vtkCutter_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine input_c(p,d) bind(c, name="vtkCutter_SetInputData")
            import c_ptr
            type(c_ptr), value :: p,d
        end subroutine
        subroutine function_c(p,f) bind(c, name="vtkCutter_SetCutFunction")
            import c_ptr
            type(c_ptr), value :: p,f
        end subroutine
        subroutine set_value_c(p,i,v) bind(c, name="vtkCutter_SetValue")
            import c_ptr, c_int, c_double
            type(c_ptr), value :: p
            integer(c_int), value :: i
            real(c_double), value :: v
        end subroutine
        function get_value_c(p,i) bind(c, name="vtkCutter_GetValue") result(v)
            import c_ptr, c_int, c_double
            type(c_ptr), value :: p
            integer(c_int), value :: i
            real(c_double) :: v
        end function
        subroutine set_count_c(p,n) bind(c, name="vtkCutter_SetNumberOfContours")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: n
        end subroutine
        function get_count_c(p) bind(c, name="vtkCutter_GetNumberOfContours") result(n)
            import c_ptr, c_int64_t
            type(c_ptr), value :: p
            integer(c_int64_t) :: n
        end function
        subroutine update_c(p) bind(c, name="vtkCutter_Update")
            import c_ptr
            type(c_ptr), value :: p
        end subroutine
        function output_c(p) bind(c, name="vtkCutter_GetOutput") result(out)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: out
        end function
        subroutine setgeneratetriangles_c(p,v) bind(c, name="vtkCutter_SetGenerateTriangles")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function getgeneratetriangles_c(p) bind(c, name="vtkCutter_GetGenerateTriangles") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine setgeneratecutscalars_c(p,v) bind(c, name="vtkCutter_SetGenerateCutScalars")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function getgeneratecutscalars_c(p) bind(c, name="vtkCutter_GetGenerateCutScalars") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine setsortby_c(p,v) bind(c, name="vtkCutter_SetSortBy")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function getsortby_c(p) bind(c, name="vtkCutter_GetSortBy") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine setoutputpointsprecision_c(p,v) bind(c, name="vtkCutter_SetOutputPointsPrecision")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        function getoutputpointsprecision_c(p) bind(c, name="vtkCutter_GetOutputPointsPrecision") result(v)
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end function
        subroutine generate_c(p,n,lo,hi) bind(c, name="vtkCutter_GenerateValues")
            import c_ptr, c_int, c_double
            type(c_ptr), value :: p
            integer(c_int), value :: n
            real(c_double), value :: lo,hi
        end subroutine
    end interface
contains
    subroutine cutter_new(this)
        class(vtkCutter), intent(inout) :: this

        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine cutter_function(this,f)
        class(vtkCutter), intent(inout) :: this
        class(vtkImplicitFunction), intent(in) :: f

        if (c_associated(this%GetInternalHandle())) &
            call function_c(this%GetInternalHandle(), f%GetInternalHandle())
    end subroutine

    subroutine input_0(this,d)
        class(vtkCutter), intent(inout) :: this
        class(vtkUnstructuredGrid), intent(in) :: d

        if (c_associated(this%GetInternalHandle())) &
            call input_c(this%GetInternalHandle(), d%GetInternalHandle())
    end subroutine

    subroutine input_1(this,d)
        class(vtkCutter), intent(inout) :: this
        class(vtkPolyData), intent(in) :: d

        if (c_associated(this%GetInternalHandle())) &
            call input_c(this%GetInternalHandle(), d%GetInternalHandle())
    end subroutine

    subroutine input_2(this,d)
        class(vtkCutter), intent(inout) :: this
        class(vtkImageData), intent(in) :: d

        if (c_associated(this%GetInternalHandle())) &
            call input_c(this%GetInternalHandle(), d%GetInternalHandle())
    end subroutine

    subroutine input_3(this,d)
        class(vtkCutter), intent(inout) :: this
        class(vtkRectilinearGrid), intent(in) :: d

        if (c_associated(this%GetInternalHandle())) &
            call input_c(this%GetInternalHandle(), d%GetInternalHandle())
    end subroutine

    subroutine input_4(this,d)
        class(vtkCutter), intent(inout) :: this
        class(vtkStructuredGrid), intent(in) :: d

        if (c_associated(this%GetInternalHandle())) &
            call input_c(this%GetInternalHandle(), d%GetInternalHandle())
    end subroutine

    subroutine input_5(this,d)
        class(vtkCutter), intent(inout) :: this
        class(vtkDataSet), intent(in) :: d

        if (c_associated(this%GetInternalHandle())) &
            call input_c(this%GetInternalHandle(), d%GetInternalHandle())
    end subroutine

    subroutine cutter_set_value(this,i,v)
        class(vtkCutter), intent(inout) :: this
        integer(ip), intent(in) :: i
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_value_c(this%GetInternalHandle(), int(i,c_int), real(v,c_double))
    end subroutine

    function cutter_get_value(this,i) result(v)
        class(vtkCutter), intent(in) :: this
        integer(ip), intent(in) :: i
        real(rp) :: v

        v = 0.0_rp
        if (c_associated(this%GetInternalHandle())) &
            v = real(get_value_c(this%GetInternalHandle(), int(i,c_int)),rp)
    end function

    subroutine cutter_set_count(this,n)
        class(vtkCutter), intent(inout) :: this
        integer(ip), intent(in) :: n

        if (c_associated(this%GetInternalHandle())) &
            call set_count_c(this%GetInternalHandle(), int(n,c_int))
    end subroutine

    function cutter_get_count(this) result(n)
        class(vtkCutter), intent(in) :: this
        integer(id) :: n

        n = 0_id
        if (c_associated(this%GetInternalHandle())) &
            n = int(get_count_c(this%GetInternalHandle()),id)
    end function

    subroutine cutter_update(this)
        class(vtkCutter), intent(inout) :: this

        if (c_associated(this%GetInternalHandle())) call update_c(this%GetInternalHandle())
    end subroutine

    subroutine cutter_output(this,out)
        class(vtkCutter), intent(in) :: this
        type(vtkPolyData), intent(inout) :: out

        call out%Delete()
        if (c_associated(this%GetInternalHandle())) &
            call out%AdoptInternalHandle(output_c(this%GetInternalHandle()))
    end subroutine
    subroutine cutter_setgeneratetriangles(this,v)
        class(vtkCutter), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call setgeneratetriangles_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
    end subroutine

    function cutter_getgeneratetriangles(this) result(v)
        class(vtkCutter), intent(in) :: this
        logical :: v

        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = getgeneratetriangles_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine cutter_generatetriangleson(this)
        class(vtkCutter), intent(inout) :: this

        call this%SetGenerateTriangles(.true.)
    end subroutine

    subroutine cutter_generatetrianglesoff(this)
        class(vtkCutter), intent(inout) :: this

        call this%SetGenerateTriangles(.false.)
    end subroutine

    subroutine cutter_setgeneratecutscalars(this,v)
        class(vtkCutter), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call setgeneratecutscalars_c(this%GetInternalHandle(), merge(1_c_int,0_c_int,v))
    end subroutine

    function cutter_getgeneratecutscalars(this) result(v)
        class(vtkCutter), intent(in) :: this
        logical :: v

        v = .false.
        if (c_associated(this%GetInternalHandle())) &
            v = getgeneratecutscalars_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine cutter_generatecutscalarson(this)
        class(vtkCutter), intent(inout) :: this

        call this%SetGenerateCutScalars(.true.)
    end subroutine

    subroutine cutter_generatecutscalarsoff(this)
        class(vtkCutter), intent(inout) :: this

        call this%SetGenerateCutScalars(.false.)
    end subroutine

    subroutine cutter_setsortby(this,v)
        class(vtkCutter), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call setsortby_c(this%GetInternalHandle(), int(v,c_int))
    end subroutine

    function cutter_getsortby(this) result(v)
        class(vtkCutter), intent(in) :: this
        integer(ip) :: v

        v = 0_ip
        if (c_associated(this%GetInternalHandle())) &
            v = int(getsortby_c(this%GetInternalHandle()),ip)
    end function

    subroutine cutter_setsortbytosortbyvalue(this)
        class(vtkCutter), intent(inout) :: this

        call this%SetSortBy(VTK_SORT_BY_VALUE)
    end subroutine

    subroutine cutter_setsortbytosortbycell(this)
        class(vtkCutter), intent(inout) :: this

        call this%SetSortBy(VTK_SORT_BY_CELL)
    end subroutine

    subroutine cutter_setoutputpointsprecision(this,v)
        class(vtkCutter), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call setoutputpointsprecision_c(this%GetInternalHandle(), int(v,c_int))
    end subroutine

    function cutter_getoutputpointsprecision(this) result(v)
        class(vtkCutter), intent(in) :: this
        integer(ip) :: v

        v = 0_ip
        if (c_associated(this%GetInternalHandle())) &
            v = int(getoutputpointsprecision_c(this%GetInternalHandle()),ip)
    end function

    subroutine cutter_generate_limits(this,n,lo,hi)
        class(vtkCutter), intent(inout) :: this
        integer(ip), intent(in) :: n
        real(rp), intent(in) :: lo,hi

        if (c_associated(this%GetInternalHandle())) &
            call generate_c(this%GetInternalHandle(), int(n,c_int), real(lo,c_double), real(hi,c_double))
    end subroutine

    subroutine cutter_generate_range(this,n,range)
        class(vtkCutter), intent(inout) :: this
        integer(ip), intent(in) :: n
        real(rp), intent(in) :: range(2)

        call this%GenerateValues(n,range(1),range(2))
    end subroutine

    subroutine cutter_get_values(this,values)
        class(vtkCutter), intent(in) :: this
        real(rp), allocatable, intent(out) :: values(:)
        integer(id) :: n,i

        n = this%GetNumberOfContours()
        if (n > int(huge(0_ip),id)) error stop 'vtkCutter GetValues: count exceeds int range'
        allocate(values(n))
        do i = 1_id,n
            values(i) = this%GetValue(int(i-1_id,ip))
        end do
    end subroutine

    function cutter_sort_string(this) result(value)
        class(vtkCutter), intent(in) :: this
        character(:), allocatable :: value

        value = ''
        if (.not. c_associated(this%GetInternalHandle())) return
        if (this%GetSortBy() == VTK_SORT_BY_VALUE) then
            value = 'SortByValue'
        else
            value = 'SortByCell'
        end if
    end function
end module vtkCutter_m
