program test_clip_dataset_options
    use vtkClipDataSet_m, only: vtkClipDataSet
    use vtk_precision_m, only: ip
    implicit none

    type(vtkClipDataSet) :: clip
    integer(ip) :: i

    call clip%New()
    call clip%UseValueAsOffsetOn()
    if (.not. clip%GetUseValueAsOffset()) error stop 'UseValueAsOffset on'
    call clip%UseValueAsOffsetOff()
    if (clip%GetUseValueAsOffset()) error stop 'UseValueAsOffset off'
    call clip%StableClipNonLinearOn()
    if (.not. clip%GetStableClipNonLinear()) error stop 'StableClipNonLinear on'
    call clip%StableClipNonLinearOff()
    if (clip%GetStableClipNonLinear()) error stop 'StableClipNonLinear off'
    do i = 0_ip, 2_ip
        call clip%SetOutputPointsPrecision(i)
        if (clip%GetOutputPointsPrecision() /= i) error stop 'precision'
    end do
    call clip%Delete()
    print *, 'CLIP_DATASET_OPTIONS_PASS'
end program
