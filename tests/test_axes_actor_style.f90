program test_axes_actor_style
    use vtkAxesActor_m
    use vtkProperty_m, only: vtkProperty
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkAxesActor) :: axes
    type(vtkProperty) :: props(6)
    character(:), allocatable :: s
    integer :: j
    call axes%New()
    call axes%SetConeResolution(24_ip)
    if (axes%GetConeResolution() /= 24_ip) stop 1
    call axes%SetSphereResolution(24_ip)
    if (axes%GetSphereResolution() /= 24_ip) stop 1
    call axes%SetCylinderResolution(24_ip)
    if (axes%GetCylinderResolution() /= 24_ip) stop 1
    call axes%SetConeRadius(0.12_rp)
    if (abs(axes%GetConeRadius()-0.12_rp) > 1.0e-6_rp) stop 1
    call axes%SetSphereRadius(0.12_rp)
    if (abs(axes%GetSphereRadius()-0.12_rp) > 1.0e-6_rp) stop 1
    call axes%SetCylinderRadius(0.12_rp)
    if (abs(axes%GetCylinderRadius()-0.12_rp) > 1.0e-6_rp) stop 1
    call axes%SetShaftType(LINE_SHAFT)
    if (axes%GetShaftType() /= LINE_SHAFT) stop 1
    call axes%SetTipType(SPHERE_TIP)
    if (axes%GetTipType() /= SPHERE_TIP) stop 1
    call axes%SetAxisLabels(.false.)
    if (axes%GetAxisLabels()) stop 1
    call axes%ShaftTypeToCylinder()
    if (axes%GetShaftType() /= CYLINDER_SHAFT) stop 2
    call axes%ShaftTypeToLine()
    if (axes%GetShaftType() /= LINE_SHAFT) stop 2
    call axes%TipTypeToCone()
    if (axes%GetTipType() /= CONE_TIP) stop 2
    call axes%TipTypeToSphere()
    if (axes%GetTipType() /= SPHERE_TIP) stop 2
    call axes%AxisLabelsOn()
    if (axes%GetAxisLabels() .neqv. .true.) stop 2
    call axes%AxisLabelsOff()
    if (axes%GetAxisLabels() .neqv. .false.) stop 2
    call axes%SetXAxisLabelText("X direction")
    call axes%GetXAxisLabelText(s)
    if (s /= "X direction") stop 3
    call axes%SetYAxisLabelText("Y direction")
    call axes%GetYAxisLabelText(s)
    if (s /= "Y direction") stop 3
    call axes%SetZAxisLabelText("Z direction")
    call axes%GetZAxisLabelText(s)
    if (s /= "Z direction") stop 3
    call axes%GetXAxisTipProperty(props(1))
    call props(1)%SetLineWidth(1.0_rp)
    call axes%GetXAxisShaftProperty(props(2))
    call props(2)%SetLineWidth(2.0_rp)
    call axes%GetYAxisTipProperty(props(3))
    call props(3)%SetLineWidth(3.0_rp)
    call axes%GetYAxisShaftProperty(props(4))
    call props(4)%SetLineWidth(4.0_rp)
    call axes%GetZAxisTipProperty(props(5))
    call props(5)%SetLineWidth(5.0_rp)
    call axes%GetZAxisShaftProperty(props(6))
    call props(6)%SetLineWidth(6.0_rp)
    call axes%Delete()
    do j=1,6
        if (abs(props(j)%GetLineWidth()-real(j,rp)) > 1.0e-6_rp) stop 4
        call props(j)%Delete()
    end do
    print *, 'AXES_ACTOR_STYLE_PASS'
end program
