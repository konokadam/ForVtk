program test_clip_table_options
    use vtkTableBasedClipDataSet_m, only: vtkTableBasedClipDataSet
    use vtk_precision_m, only: ip
    implicit none

    type(vtkTableBasedClipDataSet) :: clip
    integer(ip) :: i

    call clip%New()
    call clip%UseValueAsOffsetOn()
    if (.not. clip%GetUseValueAsOffset()) error stop 'UseValueAsOffset on'
    call clip%UseValueAsOffsetOff()
    if (clip%GetUseValueAsOffset()) error stop 'UseValueAsOffset off'
    call clip%GenerateClipPointTypesOn()
    if (.not. clip%GetGenerateClipPointTypes()) error stop 'GenerateClipPointTypes on'
    call clip%GenerateClipPointTypesOff()
    if (clip%GetGenerateClipPointTypes()) error stop 'GenerateClipPointTypes off'
    do i = 0_ip, 2_ip
        call clip%SetOutputPointsPrecision(i)
        if (clip%GetOutputPointsPrecision() /= i) error stop 'precision'
    end do
    call clip%Delete()
    print *, 'CLIP_TABLE_OPTIONS_PASS'
end program
