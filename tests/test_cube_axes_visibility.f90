program test_cube_axes_visibility
    use vtkCubeAxesActor_m, only: vtkCubeAxesActor
    implicit none
    type(vtkCubeAxesActor) :: axes

    call axes%New()

    call axes%SetXAxisVisibility(.true.)
    if (.not. axes%GetXAxisVisibility()) stop 1
    call axes%XAxisVisibilityOff()
    if (axes%GetXAxisVisibility()) stop 2
    call axes%XAxisVisibilityOn()
    if (.not. axes%GetXAxisVisibility()) stop 3
    call axes%SetXAxisVisibility(.false.)
    if (axes%GetXAxisVisibility()) stop 4

    call axes%SetXAxisLabelVisibility(.true.)
    if (.not. axes%GetXAxisLabelVisibility()) stop 1
    call axes%XAxisLabelVisibilityOff()
    if (axes%GetXAxisLabelVisibility()) stop 2
    call axes%XAxisLabelVisibilityOn()
    if (.not. axes%GetXAxisLabelVisibility()) stop 3
    call axes%SetXAxisLabelVisibility(.false.)
    if (axes%GetXAxisLabelVisibility()) stop 4

    call axes%SetXAxisTickVisibility(.true.)
    if (.not. axes%GetXAxisTickVisibility()) stop 1
    call axes%XAxisTickVisibilityOff()
    if (axes%GetXAxisTickVisibility()) stop 2
    call axes%XAxisTickVisibilityOn()
    if (.not. axes%GetXAxisTickVisibility()) stop 3
    call axes%SetXAxisTickVisibility(.false.)
    if (axes%GetXAxisTickVisibility()) stop 4

    call axes%SetXAxisMinorTickVisibility(.true.)
    if (.not. axes%GetXAxisMinorTickVisibility()) stop 1
    call axes%XAxisMinorTickVisibilityOff()
    if (axes%GetXAxisMinorTickVisibility()) stop 2
    call axes%XAxisMinorTickVisibilityOn()
    if (.not. axes%GetXAxisMinorTickVisibility()) stop 3
    call axes%SetXAxisMinorTickVisibility(.false.)
    if (axes%GetXAxisMinorTickVisibility()) stop 4

    call axes%SetDrawXGridlines(.true.)
    if (.not. axes%GetDrawXGridlines()) stop 1
    call axes%DrawXGridlinesOff()
    if (axes%GetDrawXGridlines()) stop 2
    call axes%DrawXGridlinesOn()
    if (.not. axes%GetDrawXGridlines()) stop 3
    call axes%SetDrawXGridlines(.false.)
    if (axes%GetDrawXGridlines()) stop 4

    call axes%SetDrawXInnerGridlines(.true.)
    if (.not. axes%GetDrawXInnerGridlines()) stop 1
    call axes%DrawXInnerGridlinesOff()
    if (axes%GetDrawXInnerGridlines()) stop 2
    call axes%DrawXInnerGridlinesOn()
    if (.not. axes%GetDrawXInnerGridlines()) stop 3
    call axes%SetDrawXInnerGridlines(.false.)
    if (axes%GetDrawXInnerGridlines()) stop 4

    call axes%SetDrawXGridpolys(.true.)
    if (.not. axes%GetDrawXGridpolys()) stop 1
    call axes%DrawXGridpolysOff()
    if (axes%GetDrawXGridpolys()) stop 2
    call axes%DrawXGridpolysOn()
    if (.not. axes%GetDrawXGridpolys()) stop 3
    call axes%SetDrawXGridpolys(.false.)
    if (axes%GetDrawXGridpolys()) stop 4

    call axes%SetYAxisVisibility(.true.)
    if (.not. axes%GetYAxisVisibility()) stop 1
    call axes%YAxisVisibilityOff()
    if (axes%GetYAxisVisibility()) stop 2
    call axes%YAxisVisibilityOn()
    if (.not. axes%GetYAxisVisibility()) stop 3
    call axes%SetYAxisVisibility(.false.)
    if (axes%GetYAxisVisibility()) stop 4

    call axes%SetYAxisLabelVisibility(.true.)
    if (.not. axes%GetYAxisLabelVisibility()) stop 1
    call axes%YAxisLabelVisibilityOff()
    if (axes%GetYAxisLabelVisibility()) stop 2
    call axes%YAxisLabelVisibilityOn()
    if (.not. axes%GetYAxisLabelVisibility()) stop 3
    call axes%SetYAxisLabelVisibility(.false.)
    if (axes%GetYAxisLabelVisibility()) stop 4

    call axes%SetYAxisTickVisibility(.true.)
    if (.not. axes%GetYAxisTickVisibility()) stop 1
    call axes%YAxisTickVisibilityOff()
    if (axes%GetYAxisTickVisibility()) stop 2
    call axes%YAxisTickVisibilityOn()
    if (.not. axes%GetYAxisTickVisibility()) stop 3
    call axes%SetYAxisTickVisibility(.false.)
    if (axes%GetYAxisTickVisibility()) stop 4

    call axes%SetYAxisMinorTickVisibility(.true.)
    if (.not. axes%GetYAxisMinorTickVisibility()) stop 1
    call axes%YAxisMinorTickVisibilityOff()
    if (axes%GetYAxisMinorTickVisibility()) stop 2
    call axes%YAxisMinorTickVisibilityOn()
    if (.not. axes%GetYAxisMinorTickVisibility()) stop 3
    call axes%SetYAxisMinorTickVisibility(.false.)
    if (axes%GetYAxisMinorTickVisibility()) stop 4

    call axes%SetDrawYGridlines(.true.)
    if (.not. axes%GetDrawYGridlines()) stop 1
    call axes%DrawYGridlinesOff()
    if (axes%GetDrawYGridlines()) stop 2
    call axes%DrawYGridlinesOn()
    if (.not. axes%GetDrawYGridlines()) stop 3
    call axes%SetDrawYGridlines(.false.)
    if (axes%GetDrawYGridlines()) stop 4

    call axes%SetDrawYInnerGridlines(.true.)
    if (.not. axes%GetDrawYInnerGridlines()) stop 1
    call axes%DrawYInnerGridlinesOff()
    if (axes%GetDrawYInnerGridlines()) stop 2
    call axes%DrawYInnerGridlinesOn()
    if (.not. axes%GetDrawYInnerGridlines()) stop 3
    call axes%SetDrawYInnerGridlines(.false.)
    if (axes%GetDrawYInnerGridlines()) stop 4

    call axes%SetDrawYGridpolys(.true.)
    if (.not. axes%GetDrawYGridpolys()) stop 1
    call axes%DrawYGridpolysOff()
    if (axes%GetDrawYGridpolys()) stop 2
    call axes%DrawYGridpolysOn()
    if (.not. axes%GetDrawYGridpolys()) stop 3
    call axes%SetDrawYGridpolys(.false.)
    if (axes%GetDrawYGridpolys()) stop 4

    call axes%SetZAxisVisibility(.true.)
    if (.not. axes%GetZAxisVisibility()) stop 1
    call axes%ZAxisVisibilityOff()
    if (axes%GetZAxisVisibility()) stop 2
    call axes%ZAxisVisibilityOn()
    if (.not. axes%GetZAxisVisibility()) stop 3
    call axes%SetZAxisVisibility(.false.)
    if (axes%GetZAxisVisibility()) stop 4

    call axes%SetZAxisLabelVisibility(.true.)
    if (.not. axes%GetZAxisLabelVisibility()) stop 1
    call axes%ZAxisLabelVisibilityOff()
    if (axes%GetZAxisLabelVisibility()) stop 2
    call axes%ZAxisLabelVisibilityOn()
    if (.not. axes%GetZAxisLabelVisibility()) stop 3
    call axes%SetZAxisLabelVisibility(.false.)
    if (axes%GetZAxisLabelVisibility()) stop 4

    call axes%SetZAxisTickVisibility(.true.)
    if (.not. axes%GetZAxisTickVisibility()) stop 1
    call axes%ZAxisTickVisibilityOff()
    if (axes%GetZAxisTickVisibility()) stop 2
    call axes%ZAxisTickVisibilityOn()
    if (.not. axes%GetZAxisTickVisibility()) stop 3
    call axes%SetZAxisTickVisibility(.false.)
    if (axes%GetZAxisTickVisibility()) stop 4

    call axes%SetZAxisMinorTickVisibility(.true.)
    if (.not. axes%GetZAxisMinorTickVisibility()) stop 1
    call axes%ZAxisMinorTickVisibilityOff()
    if (axes%GetZAxisMinorTickVisibility()) stop 2
    call axes%ZAxisMinorTickVisibilityOn()
    if (.not. axes%GetZAxisMinorTickVisibility()) stop 3
    call axes%SetZAxisMinorTickVisibility(.false.)
    if (axes%GetZAxisMinorTickVisibility()) stop 4

    call axes%SetDrawZGridlines(.true.)
    if (.not. axes%GetDrawZGridlines()) stop 1
    call axes%DrawZGridlinesOff()
    if (axes%GetDrawZGridlines()) stop 2
    call axes%DrawZGridlinesOn()
    if (.not. axes%GetDrawZGridlines()) stop 3
    call axes%SetDrawZGridlines(.false.)
    if (axes%GetDrawZGridlines()) stop 4

    call axes%SetDrawZInnerGridlines(.true.)
    if (.not. axes%GetDrawZInnerGridlines()) stop 1
    call axes%DrawZInnerGridlinesOff()
    if (axes%GetDrawZInnerGridlines()) stop 2
    call axes%DrawZInnerGridlinesOn()
    if (.not. axes%GetDrawZInnerGridlines()) stop 3
    call axes%SetDrawZInnerGridlines(.false.)
    if (axes%GetDrawZInnerGridlines()) stop 4

    call axes%SetDrawZGridpolys(.true.)
    if (.not. axes%GetDrawZGridpolys()) stop 1
    call axes%DrawZGridpolysOff()
    if (axes%GetDrawZGridpolys()) stop 2
    call axes%DrawZGridpolysOn()
    if (.not. axes%GetDrawZGridpolys()) stop 3
    call axes%SetDrawZGridpolys(.false.)
    if (axes%GetDrawZGridpolys()) stop 4

    call axes%Delete()
    print *, "CUBE_AXES_VISIBILITY_PASS"
end program
