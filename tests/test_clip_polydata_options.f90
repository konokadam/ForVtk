program test_clip_polydata_options
    use vtkClipPolyData_m, only: vtkClipPolyData
    use vtk_precision_m, only: ip
    implicit none

    type(vtkClipPolyData) :: clip
    integer(ip) :: i

    call clip%New()
    do i = 0_ip, 2_ip
        call clip%SetOutputPointsPrecision(i)
        if (clip%GetOutputPointsPrecision() /= i) error stop 'precision'
    end do
    call clip%Delete()
    print *, 'CLIP_POLYDATA_OPTIONS_PASS'
end program
