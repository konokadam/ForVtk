program test_text_property
    use vtkTextProperty_m
    use vtk_precision_m, only: rp, ip
    implicit none
    type(vtkTextProperty) :: prop
    real(rp) :: rgb(3)
    call prop%New()
    call prop%SetColor([0.2_rp,0.4_rp,0.6_rp])
    call prop%GetColor(rgb)
    if (any(abs(rgb-[0.2_rp,0.4_rp,0.6_rp]) > 1.e-6_rp)) stop 1
    call prop%SetBackgroundColor([0.2_rp,0.4_rp,0.6_rp])
    call prop%GetBackgroundColor(rgb)
    if (any(abs(rgb-[0.2_rp,0.4_rp,0.6_rp]) > 1.e-6_rp)) stop 1
    call prop%SetOpacity(0.75_rp)
    if (abs(prop%GetOpacity()-0.75_rp) > 1.e-6_rp) stop 2
    call prop%SetBackgroundOpacity(0.75_rp)
    if (abs(prop%GetBackgroundOpacity()-0.75_rp) > 1.e-6_rp) stop 2
    call prop%SetFontSize(18_ip)
    if (prop%GetFontSize() /= 18_ip) stop 2
    call prop%SetBold(.true.)
    if (.not. prop%GetBold()) stop 2
    call prop%BoldOn()
    if (.not. prop%GetBold()) stop 3
    call prop%BoldOff()
    if (prop%GetBold()) stop 3
    call prop%SetItalic(.true.)
    if (.not. prop%GetItalic()) stop 2
    call prop%ItalicOn()
    if (.not. prop%GetItalic()) stop 3
    call prop%ItalicOff()
    if (prop%GetItalic()) stop 3
    call prop%SetShadow(.true.)
    if (.not. prop%GetShadow()) stop 2
    call prop%ShadowOn()
    if (.not. prop%GetShadow()) stop 3
    call prop%ShadowOff()
    if (prop%GetShadow()) stop 3
    call prop%SetOrientation(0.75_rp)
    if (abs(prop%GetOrientation()-0.75_rp) > 1.e-6_rp) stop 2
    call prop%SetLineSpacing(0.75_rp)
    if (abs(prop%GetLineSpacing()-0.75_rp) > 1.e-6_rp) stop 2
    call prop%Delete()
    print *, "TEXT_PROPERTY_PASS"
end program
