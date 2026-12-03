module vtkAxesActor_m
    use iso_c_binding, only: c_ptr, c_double, c_int, c_associated, c_char, c_null_char
    use vtkProperty_m, only: vtkProperty
    use vtkObjectHandle_m, only: vtkObjectHandle
    use vtk_precision_m, only: rp, ip
    implicit none
    private
    public :: vtkAxesActor
    integer(ip), parameter, public :: CYLINDER_SHAFT = 0_ip
    integer(ip), parameter, public :: LINE_SHAFT = 1_ip
    integer(ip), parameter, public :: USER_DEFINED_SHAFT = 2_ip
    integer(ip), parameter, public :: CONE_TIP = 0_ip
    integer(ip), parameter, public :: SPHERE_TIP = 1_ip
    integer(ip), parameter, public :: USER_DEFINED_TIP = 2_ip
    type, extends(vtkObjectHandle) :: vtkAxesActor
    contains
        procedure :: New => make
        procedure :: SetTotalLength => set_totallength
        procedure :: GetTotalLength => get_totallength
        procedure :: SetNormalizedShaftLength => set_normalizedshaftlength
        procedure :: GetNormalizedShaftLength => get_normalizedshaftlength
        procedure :: SetNormalizedTipLength => set_normalizedtiplength
        procedure :: GetNormalizedTipLength => get_normalizedtiplength
        procedure :: SetNormalizedLabelPosition => set_normalizedlabelposition
        procedure :: GetNormalizedLabelPosition => get_normalizedlabelposition
        procedure :: SetConeResolution => set_coneresolution
        procedure :: GetConeResolution => get_coneresolution
        procedure :: SetSphereResolution => set_sphereresolution
        procedure :: GetSphereResolution => get_sphereresolution
        procedure :: SetCylinderResolution => set_cylinderresolution
        procedure :: GetCylinderResolution => get_cylinderresolution
        procedure :: SetConeRadius => set_coneradius
        procedure :: GetConeRadius => get_coneradius
        procedure :: SetSphereRadius => set_sphereradius
        procedure :: GetSphereRadius => get_sphereradius
        procedure :: SetCylinderRadius => set_cylinderradius
        procedure :: GetCylinderRadius => get_cylinderradius
        procedure :: SetShaftType => set_shafttype
        procedure :: GetShaftType => get_shafttype
        procedure :: SetTipType => set_tiptype
        procedure :: GetTipType => get_tiptype
        procedure :: SetAxisLabels => set_axislabels
        procedure :: GetAxisLabels => get_axislabels
        procedure :: ShaftTypeToCylinder => shafttypetocylinder
        procedure :: ShaftTypeToLine => shafttypetoline
        procedure :: TipTypeToCone => tiptypetocone
        procedure :: TipTypeToSphere => tiptypetosphere
        procedure :: AxisLabelsOn => axislabelson
        procedure :: AxisLabelsOff => axislabelsoff
        procedure :: SetXAxisLabelText => set_xaxislabeltext
        procedure :: GetXAxisLabelText => get_xaxislabeltext
        procedure :: SetYAxisLabelText => set_yaxislabeltext
        procedure :: GetYAxisLabelText => get_yaxislabeltext
        procedure :: SetZAxisLabelText => set_zaxislabeltext
        procedure :: GetZAxisLabelText => get_zaxislabeltext
        procedure :: GetXAxisTipProperty => get_xaxistipproperty
        procedure :: GetXAxisShaftProperty => get_xaxisshaftproperty
        procedure :: GetYAxisTipProperty => get_yaxistipproperty
        procedure :: GetYAxisShaftProperty => get_yaxisshaftproperty
        procedure :: GetZAxisTipProperty => get_zaxistipproperty
        procedure :: GetZAxisShaftProperty => get_zaxisshaftproperty
    end type
    interface
        function new_c() bind(c,name='vtkAxesActor_New') result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine set_totallength_c(p,v) bind(c,name='vtkAxesActor_SetTotalLength')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_totallength_c(p,v) bind(c,name='vtkAxesActor_GetTotalLength')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_normalizedshaftlength_c(p,v) bind(c,name='vtkAxesActor_SetNormalizedShaftLength')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_normalizedshaftlength_c(p,v) bind(c,name='vtkAxesActor_GetNormalizedShaftLength')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_normalizedtiplength_c(p,v) bind(c,name='vtkAxesActor_SetNormalizedTipLength')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_normalizedtiplength_c(p,v) bind(c,name='vtkAxesActor_GetNormalizedTipLength')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_normalizedlabelposition_c(p,v) bind(c,name='vtkAxesActor_SetNormalizedLabelPosition')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_normalizedlabelposition_c(p,v) bind(c,name='vtkAxesActor_GetNormalizedLabelPosition')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_coneresolution_c(p,v) bind(c,name='vtkAxesActor_SetConeResolution')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        integer(c_int) function get_coneresolution_c(p) bind(c,name='vtkAxesActor_GetConeResolution')
            import c_ptr, c_int
            type(c_ptr), value :: p
        end function
        subroutine set_sphereresolution_c(p,v) bind(c,name='vtkAxesActor_SetSphereResolution')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        integer(c_int) function get_sphereresolution_c(p) bind(c,name='vtkAxesActor_GetSphereResolution')
            import c_ptr, c_int
            type(c_ptr), value :: p
        end function
        subroutine set_cylinderresolution_c(p,v) bind(c,name='vtkAxesActor_SetCylinderResolution')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        integer(c_int) function get_cylinderresolution_c(p) bind(c,name='vtkAxesActor_GetCylinderResolution')
            import c_ptr, c_int
            type(c_ptr), value :: p
        end function
        subroutine set_coneradius_c(p,v) bind(c,name='vtkAxesActor_SetConeRadius')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        real(c_double) function get_coneradius_c(p) bind(c,name='vtkAxesActor_GetConeRadius')
            import c_ptr, c_double
            type(c_ptr), value :: p
        end function
        subroutine set_sphereradius_c(p,v) bind(c,name='vtkAxesActor_SetSphereRadius')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        real(c_double) function get_sphereradius_c(p) bind(c,name='vtkAxesActor_GetSphereRadius')
            import c_ptr, c_double
            type(c_ptr), value :: p
        end function
        subroutine set_cylinderradius_c(p,v) bind(c,name='vtkAxesActor_SetCylinderRadius')
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        real(c_double) function get_cylinderradius_c(p) bind(c,name='vtkAxesActor_GetCylinderRadius')
            import c_ptr, c_double
            type(c_ptr), value :: p
        end function
        subroutine set_shafttype_c(p,v) bind(c,name='vtkAxesActor_SetShaftType')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        integer(c_int) function get_shafttype_c(p) bind(c,name='vtkAxesActor_GetShaftType')
            import c_ptr, c_int
            type(c_ptr), value :: p
        end function
        subroutine set_tiptype_c(p,v) bind(c,name='vtkAxesActor_SetTipType')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        integer(c_int) function get_tiptype_c(p) bind(c,name='vtkAxesActor_GetTipType')
            import c_ptr, c_int
            type(c_ptr), value :: p
        end function
        subroutine set_axislabels_c(p,v) bind(c,name='vtkAxesActor_SetAxisLabels')
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        integer(c_int) function get_axislabels_c(p) bind(c,name='vtkAxesActor_GetAxisLabels')
            import c_ptr, c_int
            type(c_ptr), value :: p
        end function
        subroutine set_xaxislabeltext_c(p,v) bind(c,name='vtkAxesActor_SetXAxisLabelText')
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(kind=c_char), intent(in) :: v(*)
        end subroutine
        integer(c_int) function get_xaxislabeltext_c(p,v,cap) bind(c,name='vtkAxesActor_GetXAxisLabelText')
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(kind=c_char), intent(out) :: v(*)
            integer(c_int), value :: cap
        end function
        subroutine set_yaxislabeltext_c(p,v) bind(c,name='vtkAxesActor_SetYAxisLabelText')
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(kind=c_char), intent(in) :: v(*)
        end subroutine
        integer(c_int) function get_yaxislabeltext_c(p,v,cap) bind(c,name='vtkAxesActor_GetYAxisLabelText')
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(kind=c_char), intent(out) :: v(*)
            integer(c_int), value :: cap
        end function
        subroutine set_zaxislabeltext_c(p,v) bind(c,name='vtkAxesActor_SetZAxisLabelText')
            import c_ptr,c_char
            type(c_ptr), value :: p
            character(kind=c_char), intent(in) :: v(*)
        end subroutine
        integer(c_int) function get_zaxislabeltext_c(p,v,cap) bind(c,name='vtkAxesActor_GetZAxisLabelText')
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p
            character(kind=c_char), intent(out) :: v(*)
            integer(c_int), value :: cap
        end function
        function get_xaxistipproperty_c(p) bind(c,name='vtkAxesActor_GetXAxisTipProperty') result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        function get_xaxisshaftproperty_c(p) bind(c,name='vtkAxesActor_GetXAxisShaftProperty') result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        function get_yaxistipproperty_c(p) bind(c,name='vtkAxesActor_GetYAxisTipProperty') result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        function get_yaxisshaftproperty_c(p) bind(c,name='vtkAxesActor_GetYAxisShaftProperty') result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        function get_zaxistipproperty_c(p) bind(c,name='vtkAxesActor_GetZAxisTipProperty') result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        function get_zaxisshaftproperty_c(p) bind(c,name='vtkAxesActor_GetZAxisShaftProperty') result(q)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
    end interface
contains
    subroutine make(this)
        class(vtkAxesActor), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine
    subroutine set_totallength(this,v)
        class(vtkAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        if (c_associated(this%GetInternalHandle())) &
            call set_totallength_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_totallength(this,v)
        class(vtkAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_totallength_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_normalizedshaftlength(this,v)
        class(vtkAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        if (c_associated(this%GetInternalHandle())) &
            call set_normalizedshaftlength_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_normalizedshaftlength(this,v)
        class(vtkAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_normalizedshaftlength_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_normalizedtiplength(this,v)
        class(vtkAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        if (c_associated(this%GetInternalHandle())) &
            call set_normalizedtiplength_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_normalizedtiplength(this,v)
        class(vtkAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_normalizedtiplength_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_normalizedlabelposition(this,v)
        class(vtkAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        if (c_associated(this%GetInternalHandle())) &
            call set_normalizedlabelposition_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_normalizedlabelposition(this,v)
        class(vtkAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_normalizedlabelposition_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_coneresolution(this,v)
        class(vtkAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_coneresolution_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_coneresolution(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = int(get_coneresolution_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_sphereresolution(this,v)
        class(vtkAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_sphereresolution_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_sphereresolution(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = int(get_sphereresolution_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_cylinderresolution(this,v)
        class(vtkAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_cylinderresolution_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_cylinderresolution(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = int(get_cylinderresolution_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_coneradius(this,v)
        class(vtkAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        call set_coneradius_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function get_coneradius(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = real(get_coneradius_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_sphereradius(this,v)
        class(vtkAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        call set_sphereradius_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function get_sphereradius(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = real(get_sphereradius_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_cylinderradius(this,v)
        class(vtkAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        call set_cylinderradius_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    real(rp) function get_cylinderradius(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = real(get_cylinderradius_c(this%GetInternalHandle()),rp)
    end function

    subroutine set_shafttype(this,v)
        class(vtkAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_shafttype_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_shafttype(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = int(get_shafttype_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_tiptype(this,v)
        class(vtkAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v
        call set_tiptype_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    integer(ip) function get_tiptype(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = int(get_tiptype_c(this%GetInternalHandle()),ip)
    end function

    subroutine set_axislabels(this,v)
        class(vtkAxesActor), intent(inout) :: this
        logical, intent(in) :: v
        call set_axislabels_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    logical function get_axislabels(this) result(v)
        class(vtkAxesActor), intent(in) :: this
        v = get_axislabels_c(this%GetInternalHandle()) /= 0_c_int
    end function

    subroutine shafttypetocylinder(this)
        class(vtkAxesActor), intent(inout) :: this
        call this%SetShaftType(CYLINDER_SHAFT)
    end subroutine

    subroutine shafttypetoline(this)
        class(vtkAxesActor), intent(inout) :: this
        call this%SetShaftType(LINE_SHAFT)
    end subroutine

    subroutine tiptypetocone(this)
        class(vtkAxesActor), intent(inout) :: this
        call this%SetTipType(CONE_TIP)
    end subroutine

    subroutine tiptypetosphere(this)
        class(vtkAxesActor), intent(inout) :: this
        call this%SetTipType(SPHERE_TIP)
    end subroutine

    subroutine axislabelson(this)
        class(vtkAxesActor), intent(inout) :: this
        call this%SetAxisLabels(.true.)
    end subroutine

    subroutine axislabelsoff(this)
        class(vtkAxesActor), intent(inout) :: this
        call this%SetAxisLabels(.false.)
    end subroutine

    subroutine set_xaxislabeltext(this,v)
        class(vtkAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        call set_xaxislabeltext_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_xaxislabeltext(this,v)
        class(vtkAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(kind=c_char) :: probe(1)
        character(kind=c_char), allocatable :: buffer(:)
        integer(c_int) :: n,copied
        integer :: j
        n = get_xaxislabeltext_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        v(:) = ' '
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_xaxislabeltext_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j=1,min(n,copied)
            v(j:j)=buffer(j)
        end do
    end subroutine

    subroutine set_yaxislabeltext(this,v)
        class(vtkAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        call set_yaxislabeltext_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_yaxislabeltext(this,v)
        class(vtkAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(kind=c_char) :: probe(1)
        character(kind=c_char), allocatable :: buffer(:)
        integer(c_int) :: n,copied
        integer :: j
        n = get_yaxislabeltext_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        v(:) = ' '
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_yaxislabeltext_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j=1,min(n,copied)
            v(j:j)=buffer(j)
        end do
    end subroutine

    subroutine set_zaxislabeltext(this,v)
        class(vtkAxesActor), intent(inout) :: this
        character(*), intent(in) :: v
        call set_zaxislabeltext_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_zaxislabeltext(this,v)
        class(vtkAxesActor), intent(in) :: this
        character(:), allocatable, intent(out) :: v
        character(kind=c_char) :: probe(1)
        character(kind=c_char), allocatable :: buffer(:)
        integer(c_int) :: n,copied
        integer :: j
        n = get_zaxislabeltext_c(this%GetInternalHandle(),probe,0_c_int)
        allocate(character(len=n) :: v)
        v(:) = ' '
        if (n == 0) return
        allocate(buffer(n+1))
        copied = get_zaxislabeltext_c(this%GetInternalHandle(),buffer,n+1_c_int)
        do j=1,min(n,copied)
            v(j:j)=buffer(j)
        end do
    end subroutine

    subroutine get_xaxistipproperty(this,property)
        class(vtkAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q
        q = get_xaxistipproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine get_xaxisshaftproperty(this,property)
        class(vtkAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q
        q = get_xaxisshaftproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine get_yaxistipproperty(this,property)
        class(vtkAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q
        q = get_yaxistipproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine get_yaxisshaftproperty(this,property)
        class(vtkAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q
        q = get_yaxisshaftproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine get_zaxistipproperty(this,property)
        class(vtkAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q
        q = get_zaxistipproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

    subroutine get_zaxisshaftproperty(this,property)
        class(vtkAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: property
        type(c_ptr) :: q
        q = get_zaxisshaftproperty_c(this%GetInternalHandle())
        call property%Delete()
        call property%AdoptInternalHandle(q)
    end subroutine

end module
