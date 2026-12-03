program test_axis_actor
    use vtkAxisActor_m
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkAxisActor) :: axis
    real(rp) :: v, v2(2), v3(3)

    call axis%New()
    call axis%SetPoint1([1.0_rp, 2.0_rp, 3.0_rp])
    call axis%GetPoint1(v3)
    if (any(abs(v3-[1.0_rp, 2.0_rp, 3.0_rp])>1.e-10_rp)) error stop "Point1"

    call axis%SetPoint2([1.0_rp, 2.0_rp, 3.0_rp])
    call axis%GetPoint2(v3)
    if (any(abs(v3-[1.0_rp, 2.0_rp, 3.0_rp])>1.e-10_rp)) error stop "Point2"

    call axis%SetRange([0.0_rp, 10.0_rp])
    call axis%GetRange(v2)
    if (any(abs(v2-[0.0_rp, 10.0_rp])>1.e-10_rp)) error stop "Range"

    call axis%SetMajorTickSize(2.0_rp)
    call axis%GetMajorTickSize(v)
    if (abs(v-2.0_rp)>1.e-10_rp) error stop "MajorTickSize"

    call axis%SetMinorTickSize(2.0_rp)
    call axis%GetMinorTickSize(v)
    if (abs(v-2.0_rp)>1.e-10_rp) error stop "MinorTickSize"

    call axis%SetMajorRangeStart(2.0_rp)
    call axis%GetMajorRangeStart(v)
    if (abs(v-2.0_rp)>1.e-10_rp) error stop "MajorRangeStart"

    call axis%SetMinorRangeStart(2.0_rp)
    call axis%GetMinorRangeStart(v)
    if (abs(v-2.0_rp)>1.e-10_rp) error stop "MinorRangeStart"

    call axis%SetDeltaRangeMajor(2.0_rp)
    call axis%GetDeltaRangeMajor(v)
    if (abs(v-2.0_rp)>1.e-10_rp) error stop "DeltaRangeMajor"

    call axis%SetDeltaRangeMinor(2.0_rp)
    call axis%GetDeltaRangeMinor(v)
    if (abs(v-2.0_rp)>1.e-10_rp) error stop "DeltaRangeMinor"

    call axis%SetMajorStart(1_ip, 2.0_rp)
    call axis%GetMajorStart(1_ip, v)
    if (abs(v-2.0_rp)>1.e-10_rp) error stop "MajorStart"

    call axis%SetDeltaMajor(1_ip, 2.0_rp)
    call axis%GetDeltaMajor(1_ip, v)
    if (abs(v-2.0_rp)>1.e-10_rp) error stop "DeltaMajor"
    call axis%Delete()
    print *, "AXIS_ACTOR_BASIC_PASS"
end program
