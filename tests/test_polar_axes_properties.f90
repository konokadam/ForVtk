program test_polar_axes_properties
    use iso_c_binding, only: c_associated
    use vtk_precision_m, only: rp, ip
    use vtkPolarAxesActor_m, only: vtkPolarAxesActor
    use vtkProperty_m, only: vtkProperty
    use vtkTextProperty_m, only: vtkTextProperty
    implicit none
    type(vtkPolarAxesActor) :: polar
    type(vtkProperty) :: line
    type(vtkTextProperty) :: text

    call polar%New()
    call line%New()
    call line%SetLineWidth(1.0_rp)
    call polar%SetPolarAxisProperty(line)
    call line%Delete()
    call polar%GetPolarAxisProperty(line)
    if (.not. c_associated(line%GetInternalHandle())) stop 1
    if (abs(line%GetLineWidth()-1.0_rp) > 1.e-6_rp) stop 11
    call line%Delete()

    call line%New()
    call line%SetLineWidth(2.0_rp)
    call polar%SetLastRadialAxisProperty(line)
    call line%Delete()
    call polar%GetLastRadialAxisProperty(line)
    if (.not. c_associated(line%GetInternalHandle())) stop 2
    if (abs(line%GetLineWidth()-2.0_rp) > 1.e-6_rp) stop 12
    call line%Delete()

    call line%New()
    call line%SetLineWidth(3.0_rp)
    call polar%SetSecondaryRadialAxesProperty(line)
    call line%Delete()
    call polar%GetSecondaryRadialAxesProperty(line)
    if (.not. c_associated(line%GetInternalHandle())) stop 3
    if (abs(line%GetLineWidth()-3.0_rp) > 1.e-6_rp) stop 13
    call line%Delete()

    call line%New()
    call line%SetLineWidth(4.0_rp)
    call polar%SetPolarArcsProperty(line)
    call line%Delete()
    call polar%GetPolarArcsProperty(line)
    if (.not. c_associated(line%GetInternalHandle())) stop 4
    if (abs(line%GetLineWidth()-4.0_rp) > 1.e-6_rp) stop 14
    call line%Delete()

    call line%New()
    call line%SetLineWidth(5.0_rp)
    call polar%SetSecondaryPolarArcsProperty(line)
    call line%Delete()
    call polar%GetSecondaryPolarArcsProperty(line)
    if (.not. c_associated(line%GetInternalHandle())) stop 5
    if (abs(line%GetLineWidth()-5.0_rp) > 1.e-6_rp) stop 15
    call line%Delete()

    call text%New()
    call text%SetFontSize(18_ip)
    call polar%SetPolarAxisTitleTextProperty(text)
    call text%Delete()
    call polar%GetPolarAxisTitleTextProperty(text)
    if (.not. c_associated(text%GetInternalHandle())) stop 6
    if (text%GetFontSize() /= 18_ip) stop 16
    call text%Delete()

    call text%New()
    call text%SetFontSize(19_ip)
    call polar%SetPolarAxisLabelTextProperty(text)
    call text%Delete()
    call polar%GetPolarAxisLabelTextProperty(text)
    if (.not. c_associated(text%GetInternalHandle())) stop 7
    if (text%GetFontSize() /= 19_ip) stop 17
    call text%Delete()

    call text%New()
    call text%SetFontSize(20_ip)
    call polar%SetLastRadialAxisTextProperty(text)
    call text%Delete()
    call polar%GetLastRadialAxisTextProperty(text)
    if (.not. c_associated(text%GetInternalHandle())) stop 8
    if (text%GetFontSize() /= 20_ip) stop 18
    call text%Delete()

    call text%New()
    call text%SetFontSize(21_ip)
    call polar%SetSecondaryRadialAxesTextProperty(text)
    call text%Delete()
    call polar%GetSecondaryRadialAxesTextProperty(text)
    if (.not. c_associated(text%GetInternalHandle())) stop 9
    if (text%GetFontSize() /= 21_ip) stop 19
    call text%Delete()
    call polar%GetPolarAxisProperty(line)
    call polar%GetPolarAxisTitleTextProperty(text)
    call polar%Delete()
    if (abs(line%GetLineWidth()-1.0_rp) > 1.e-6_rp) stop 30
    if (text%GetFontSize() /= 18_ip) stop 31
    call line%Delete()
    call text%Delete()
    print *, 'POLAR_AXES_PROPERTIES_PASS'
end program
