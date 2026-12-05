program example_polar_axes
    use vtk_precision_m, only: rp, ip, id
    use vtkPolarAxesActor_m, only: vtkPolarAxesActor
    use vtkCamera_m, only: vtkCamera
    use vtkProperty_m, only: vtkProperty
    use vtkTextProperty_m, only: vtkTextProperty
    use vtkRenderer_m, only: vtkRenderer
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    implicit none

    type(vtkPolarAxesActor) :: circular, elliptical
    type(vtkRenderer) :: left, right
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor

    call left%New()
    call right%New()
    call left%SetViewport(0._rp, 0._rp, 0.5_rp, 1._rp)
    call right%SetViewport(0.5_rp, 0._rp, 1._rp, 1._rp)
    call left%SetBackground(0.10_rp, 0.14_rp, 0.20_rp)
    call right%SetBackground(0.14_rp, 0.18_rp, 0.24_rp)

    call configure_polar(circular, left, 1._rp, 'Circular radius (m)')
    call configure_polar(elliptical, right, 0.6_rp, 'Elliptical radius (m)')

    call window%New()
    call window%SetSize(1400, 800)
    call window%SetWindowName('ForVtk: circular and elliptical polar axes')
    call window%AddRenderer(left)
    call window%AddRenderer(right)
    call interactor%New()
    call interactor%SetRenderWindow(window)
    call interactor%Initialize()
    call window%Render()
    print *, 'POLAR_AXES_RENDER_RETURNED'
    call interactor%Start()

    call interactor%Delete()
    call window%Delete()
    call left%Delete()
    call right%Delete()
    call circular%Delete()
    call elliptical%Delete()
    print *, 'POLAR_AXES_EXAMPLE_COMPLETED'

contains

    subroutine configure_polar(polar, renderer, ratio, heading)
        type(vtkPolarAxesActor), intent(inout) :: polar
        type(vtkRenderer), intent(inout) :: renderer
        real(rp), intent(in) :: ratio
        character(*), intent(in) :: heading
        type(vtkCamera) :: camera
        type(vtkProperty) :: line
        type(vtkTextProperty) :: text

        ! Geometry lies in the XY plane. Both panels use the same range.
        call polar%New()
        call polar%SetPole([0._rp, 0._rp, 0._rp])
        call polar%SetMaximumRadius(10._rp)
        call polar%SetMinimumRadius(0._rp)
        call polar%SetRange([0._rp, 10._rp])
        call polar%SetMinimumAngle(0._rp)
        call polar%SetMaximumAngle(90._rp)
        call polar%SetRatio(ratio)
        call polar%LogOff()

        ! Requested spacing and tick spacing are separate native settings.
        call polar%SetRequestedNumberOfRadialAxes(7_id)
        call polar%SetRequestedNumberOfPolarAxes(6_id)
        call polar%SetRequestedDeltaAngleRadialAxes(15._rp)
        call polar%SetRequestedDeltaRangePolarAxes(2._rp)
        call polar%SetDeltaRangeMajor(2._rp)
        call polar%SetDeltaRangeMinor(1._rp)
        call polar%SetDeltaAngleMajor(15._rp)
        call polar%SetDeltaAngleMinor(5._rp)
        call polar%DrawRadialGridlinesOn()
        call polar%DrawPolarArcsGridlinesOn()
        call polar%PolarAxisVisibilityOn()
        call polar%PolarArcsVisibilityOn()
        call polar%RadialAxesVisibilityOn()
        call polar%PolarTickVisibilityOn()
        call polar%AxisTickVisibilityOn()
        call polar%AxisMinorTickVisibilityOn()
        call polar%ArcTickVisibilityOn()
        call polar%ArcMinorTickVisibilityOn()
        call polar%SetTickRatioRadiusSize(0.025_rp)
        call polar%SetPolarAxisTickRatioSize(0.5_rp)
        call polar%SetArcTickRatioSize(0.5_rp)
        call polar%SetPolarAxisMajorTickThickness(2._rp)
        call polar%SetArcMajorTickThickness(2._rp)

        ! Titles and numeric labels use VTK's native format syntax.
        call polar%SetPolarAxisTitle(heading)
        call polar%SetPolarLabelFormat('{:.0f}')
        call polar%SetRadialAngleFormat('{:.0f}')
        call polar%SetRadialUnits(.true.)
        call polar%SetScreenSize(12._rp)
        call polar%PolarTitleVisibilityOn()
        call polar%PolarLabelVisibilityOn()
        call polar%RadialTitleVisibilityOn()

        ! Getters retain references; releasing the local wrapper is safe.
        call polar%GetPolarAxisProperty(line)
        call line%SetColor([1._rp, 0.85_rp, 0.45_rp])
        call line%SetLineWidth(2._rp)
        call polar%GetLastRadialAxisProperty(line)
        call line%SetColor([1._rp, 0.85_rp, 0.45_rp])
        call line%SetLineWidth(2._rp)
        call polar%GetSecondaryRadialAxesProperty(line)
        call line%SetColor([0.45_rp, 0.65_rp, 0.80_rp])
        call polar%GetPolarArcsProperty(line)
        call line%SetColor([0.65_rp, 0.85_rp, 1._rp])
        call line%SetLineWidth(2._rp)
        call polar%GetSecondaryPolarArcsProperty(line)
        call line%SetColor([0.45_rp, 0.65_rp, 0.80_rp])
        call line%Delete()

        call polar%GetPolarAxisTitleTextProperty(text)
        call text%SetColor([1._rp, 0.85_rp, 0.45_rp])
        call text%BoldOn()
        call polar%GetPolarAxisLabelTextProperty(text)
        call text%SetColor([1._rp, 1._rp, 1._rp])
        call polar%GetLastRadialAxisTextProperty(text)
        call text%SetColor([1._rp, 1._rp, 1._rp])
        call polar%GetSecondaryRadialAxesTextProperty(text)
        call text%SetColor([0.8_rp, 0.9_rp, 1._rp])
        call text%Delete()

        call renderer%GetActiveCamera(camera)
        call polar%SetCamera(camera)
        call renderer%AddActor(polar)
        call renderer%ResetCamera()
        call camera%Zoom(0.75_rp)
        call camera%Delete()
    end subroutine configure_polar
end program example_polar_axes
