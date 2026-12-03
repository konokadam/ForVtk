program test_axes_actor
    use vtkAxesActor_m
    use vtkRenderer_m
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkAxesActor) :: axes
    type(vtkRenderer) :: renderer
    real(rp) :: v(3)
    call axes%New()
    call axes%SetTotalLength([2.0_rp,3.0_rp,4.0_rp])
    call axes%GetTotalLength(v)
    if (any(abs(v-[2.0_rp,3.0_rp,4.0_rp]) > 1.0e-6_rp)) stop 1
    call axes%SetNormalizedShaftLength([0.2_rp,0.3_rp,0.4_rp])
    call axes%GetNormalizedShaftLength(v)
    if (any(abs(v-[0.2_rp,0.3_rp,0.4_rp]) > 1.0e-6_rp)) stop 2
    call axes%SetNormalizedTipLength([0.2_rp,0.3_rp,0.4_rp])
    call axes%GetNormalizedTipLength(v)
    if (any(abs(v-[0.2_rp,0.3_rp,0.4_rp]) > 1.0e-6_rp)) stop 3
    call axes%SetNormalizedLabelPosition([0.2_rp,0.3_rp,0.4_rp])
    call axes%GetNormalizedLabelPosition(v)
    if (any(abs(v-[0.2_rp,0.3_rp,0.4_rp]) > 1.0e-6_rp)) stop 4
    call renderer%New()
    call renderer%AddActor(axes)
    call axes%Delete()
    call renderer%Delete()
    print *, 'AXES_ACTOR_BASIC_PASS'
end program
