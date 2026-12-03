program test_cube_axes_lines
    use vtkCubeAxesActor_m, only: vtkCubeAxesActor
    use vtkProperty_m, only: vtkProperty
    use vtk_precision_m, only: rp
    implicit none
    type(vtkCubeAxesActor) :: axes
    type(vtkProperty) :: props(12), replacement, check
    integer :: i
    real(rp) :: rgb(3)

    call axes%New()
    call axes%GetXAxesLinesProperty(props(1))
    call props(1)%SetLineWidth(1.0_rp)
    call props(1)%SetColor([1.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(1)%SetOpacity(1.0_rp/16.0_rp)

    call axes%SetXAxesLinesProperty(props(1))

    call axes%GetXAxesGridlinesProperty(props(2))
    call props(2)%SetLineWidth(2.0_rp)
    call props(2)%SetColor([2.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(2)%SetOpacity(2.0_rp/16.0_rp)

    call axes%SetXAxesGridlinesProperty(props(2))

    call axes%GetXAxesInnerGridlinesProperty(props(3))
    call props(3)%SetLineWidth(3.0_rp)
    call props(3)%SetColor([3.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(3)%SetOpacity(3.0_rp/16.0_rp)

    call axes%SetXAxesInnerGridlinesProperty(props(3))

    call axes%GetXAxesGridpolysProperty(props(4))
    call props(4)%SetLineWidth(4.0_rp)
    call props(4)%SetColor([4.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(4)%SetOpacity(4.0_rp/16.0_rp)

    call axes%SetXAxesGridpolysProperty(props(4))

    call axes%GetYAxesLinesProperty(props(5))
    call props(5)%SetLineWidth(5.0_rp)
    call props(5)%SetColor([5.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(5)%SetOpacity(5.0_rp/16.0_rp)

    call axes%SetYAxesLinesProperty(props(5))

    call axes%GetYAxesGridlinesProperty(props(6))
    call props(6)%SetLineWidth(6.0_rp)
    call props(6)%SetColor([6.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(6)%SetOpacity(6.0_rp/16.0_rp)

    call axes%SetYAxesGridlinesProperty(props(6))

    call axes%GetYAxesInnerGridlinesProperty(props(7))
    call props(7)%SetLineWidth(7.0_rp)
    call props(7)%SetColor([7.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(7)%SetOpacity(7.0_rp/16.0_rp)

    call axes%SetYAxesInnerGridlinesProperty(props(7))

    call axes%GetYAxesGridpolysProperty(props(8))
    call props(8)%SetLineWidth(8.0_rp)
    call props(8)%SetColor([8.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(8)%SetOpacity(8.0_rp/16.0_rp)

    call axes%SetYAxesGridpolysProperty(props(8))

    call axes%GetZAxesLinesProperty(props(9))
    call props(9)%SetLineWidth(9.0_rp)
    call props(9)%SetColor([9.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(9)%SetOpacity(9.0_rp/16.0_rp)

    call axes%SetZAxesLinesProperty(props(9))

    call axes%GetZAxesGridlinesProperty(props(10))
    call props(10)%SetLineWidth(10.0_rp)
    call props(10)%SetColor([10.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(10)%SetOpacity(10.0_rp/16.0_rp)

    call axes%SetZAxesGridlinesProperty(props(10))

    call axes%GetZAxesInnerGridlinesProperty(props(11))
    call props(11)%SetLineWidth(11.0_rp)
    call props(11)%SetColor([11.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(11)%SetOpacity(11.0_rp/16.0_rp)

    call axes%SetZAxesInnerGridlinesProperty(props(11))

    call axes%GetZAxesGridpolysProperty(props(12))
    call props(12)%SetLineWidth(12.0_rp)
    call props(12)%SetColor([12.0_rp/16.0_rp, 0.25_rp, 0.5_rp])
    call props(12)%SetOpacity(12.0_rp/16.0_rp)

    call axes%SetZAxesGridpolysProperty(props(12))

    call replacement%New()
    call replacement%SetLineWidth(15.0_rp)
    call axes%SetXAxesLinesProperty(replacement)
    call replacement%Delete()
    call axes%GetXAxesLinesProperty(check)
    if (abs(check%GetLineWidth()-15.0_rp)>1.e-6_rp) stop 1
    call check%Delete()
    call axes%Delete()

    ! Retained properties remain valid after actor deletion.
    do i=2,12
        if (abs(props(i)%GetLineWidth()-real(i,rp))>1.e-6_rp) stop 2
        call props(i)%GetColor(rgb)
        if (any(abs(rgb-[real(i,rp)/16.0_rp,0.25_rp,0.5_rp])>1.e-6_rp)) stop 3
        if (abs(props(i)%GetOpacity()-real(i,rp)/16.0_rp)>1.e-6_rp) stop 4
    end do
    do i=1,12
        call props(i)%Delete()
    end do
    print *, 'CUBE_AXES_LINES_PASS'
end program
