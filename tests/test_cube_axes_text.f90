program test_cube_axes_text
    use vtkCubeAxesActor_m
    use vtkTextProperty_m
    use vtk_precision_m, only: ip, rp
    use iso_c_binding, only: c_associated
    implicit none
    type(vtkCubeAxesActor) :: axes
    type(vtkTextProperty) :: title, label, again
    integer(ip) :: i
    real(rp) :: rgb(3)

    call axes%New()
    do i=0_ip,2_ip
        call axes%GetTitleTextProperty(i,title)
        call axes%GetLabelTextProperty(i,label)
        call title%SetColor([real(i,rp)/2,0.2_rp,0.3_rp])
        call label%SetFontSize(15_ip+i)
        call title%SetFontFamilyToCourier()
        call title%SetJustificationToRight()
        call title%SetVerticalJustificationToTop()
    end do
    do i=0_ip,2_ip
        call axes%GetTitleTextProperty(i,title)
        call axes%GetLabelTextProperty(i,label)
        call title%GetColor(rgb)
        if (abs(rgb(1)-real(i,rp)/2)>1.e-6_rp) stop 1
        if (label%GetFontSize()/=15_ip+i) stop 2
        call axes%GetTitleTextProperty(i,again)
        if (.not.c_associated(title%GetInternalHandle(),again%GetInternalHandle())) stop 3
        if (title%GetFontFamily()/=again%GetFontFamily()) stop 4
    end do
    call title%SetFontFamilyToArial()
    i=title%GetFontFamily()
    call title%SetFontFamilyToTimes()
    if (title%GetFontFamily()==i) stop 5
    call title%SetFontFamily(i)
    if (title%GetFontFamily()/=i) stop 6
    call title%SetJustificationToLeft()
    i=title%GetJustification()
    call title%SetJustificationToCentered()
    if (title%GetJustification()==i) stop 7
    call title%SetJustification(i)
    if (title%GetJustification()/=i) stop 8
    call title%SetVerticalJustificationToBottom()
    i=title%GetVerticalJustification()
    call title%SetVerticalJustificationToCentered()
    if (title%GetVerticalJustification()==i) stop 9
    call title%SetVerticalJustification(i)
    if (title%GetVerticalJustification()/=i) stop 10
    call axes%Delete()
    if (label%GetFontSize()/=17_ip) stop 11
    call title%Delete()
    call label%Delete()
    call again%Delete()
    print *, 'CUBE_AXES_TEXT_PASS'
end program
