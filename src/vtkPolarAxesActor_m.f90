module vtkPolarAxesActor_m
    use iso_c_binding, only: c_ptr, c_null_ptr, c_associated, c_double, c_int, c_int64_t, c_char, c_null_char
    use vtk_precision_m, only: rp, id, ip
    use vtkActor_m, only: vtkActor
    use vtkCamera_m, only: vtkCamera
    use vtkProperty_m, only: vtkProperty
    use vtkTextProperty_m, only: vtkTextProperty
    implicit none
    private
    public :: vtkPolarAxesActor

    type, extends(vtkActor) :: vtkPolarAxesActor
    contains
        procedure :: New => make
        procedure :: SetCamera => set_camera
        procedure :: GetCamera => get_camera
        procedure :: SetPole => set_pole
        procedure :: GetPole => get_pole
        procedure :: SetRange => set_range
        procedure :: GetRange => get_range
        procedure :: SetMinimumRadius => set_minimumradius
        procedure :: GetMinimumRadius => get_minimumradius
        procedure :: SetMaximumRadius => set_maximumradius
        procedure :: GetMaximumRadius => get_maximumradius
        procedure :: SetMinimumAngle => set_minimumangle
        procedure :: GetMinimumAngle => get_minimumangle
        procedure :: SetMaximumAngle => set_maximumangle
        procedure :: GetMaximumAngle => get_maximumangle
        procedure :: SetRequestedNumberOfRadialAxes => set_requestednumberofradialaxes
        procedure :: GetRequestedNumberOfRadialAxes => get_requestednumberofradialaxes
        procedure :: SetRequestedNumberOfPolarAxes => set_requestednumberofpolaraxes
        procedure :: GetRequestedNumberOfPolarAxes => get_requestednumberofpolaraxes
        procedure :: SetDeltaRangeMajor => set_deltarangemajor
        procedure :: GetDeltaRangeMajor => get_deltarangemajor
        procedure :: SetDeltaRangeMinor => set_deltarangeminor
        procedure :: GetDeltaRangeMinor => get_deltarangeminor
        procedure :: SetRequestedDeltaRangePolarAxes => set_requesteddeltarangepolaraxes
        procedure :: GetRequestedDeltaRangePolarAxes => get_requesteddeltarangepolaraxes
        procedure :: SetDeltaAngleMajor => set_deltaanglemajor
        procedure :: GetDeltaAngleMajor => get_deltaanglemajor
        procedure :: SetDeltaAngleMinor => set_deltaangleminor
        procedure :: GetDeltaAngleMinor => get_deltaangleminor
        procedure :: SetRequestedDeltaAngleRadialAxes => set_requesteddeltaangleradialaxes
        procedure :: GetRequestedDeltaAngleRadialAxes => get_requesteddeltaangleradialaxes
        procedure :: SetDrawRadialGridlines => set_drawradialgridlines
        procedure :: GetDrawRadialGridlines => get_drawradialgridlines
        procedure :: DrawRadialGridlinesOn => drawradialgridlines_on
        procedure :: DrawRadialGridlinesOff => drawradialgridlines_off
        procedure :: SetDrawPolarArcsGridlines => set_drawpolararcsgridlines
        procedure :: GetDrawPolarArcsGridlines => get_drawpolararcsgridlines
        procedure :: DrawPolarArcsGridlinesOn => drawpolararcsgridlines_on
        procedure :: DrawPolarArcsGridlinesOff => drawpolararcsgridlines_off
        procedure :: SetAxisTickMatchesPolarAxes => set_axistickmatchespolaraxes
        procedure :: GetAxisTickMatchesPolarAxes => get_axistickmatchespolaraxes
        procedure :: AxisTickMatchesPolarAxesOn => axistickmatchespolaraxes_on
        procedure :: AxisTickMatchesPolarAxesOff => axistickmatchespolaraxes_off
        procedure :: SetArcTickMatchesRadialAxes => set_arctickmatchesradialaxes
        procedure :: GetArcTickMatchesRadialAxes => get_arctickmatchesradialaxes
        procedure :: ArcTickMatchesRadialAxesOn => arctickmatchesradialaxes_on
        procedure :: ArcTickMatchesRadialAxesOff => arctickmatchesradialaxes_off
        procedure :: SetLog => set_log
        procedure :: GetLog => get_log
        procedure :: LogOn => log_on
        procedure :: LogOff => log_off
        procedure :: SetPolarAxisVisibility => set_polaraxisvisibility
        procedure :: GetPolarAxisVisibility => get_polaraxisvisibility
        procedure :: PolarAxisVisibilityOn => polaraxisvisibility_on
        procedure :: PolarAxisVisibilityOff => polaraxisvisibility_off
        procedure :: SetPolarTitleVisibility => set_polartitlevisibility
        procedure :: GetPolarTitleVisibility => get_polartitlevisibility
        procedure :: PolarTitleVisibilityOn => polartitlevisibility_on
        procedure :: PolarTitleVisibilityOff => polartitlevisibility_off
        procedure :: SetPolarLabelVisibility => set_polarlabelvisibility
        procedure :: GetPolarLabelVisibility => get_polarlabelvisibility
        procedure :: PolarLabelVisibilityOn => polarlabelvisibility_on
        procedure :: PolarLabelVisibilityOff => polarlabelvisibility_off
        procedure :: SetPolarTickVisibility => set_polartickvisibility
        procedure :: GetPolarTickVisibility => get_polartickvisibility
        procedure :: PolarTickVisibilityOn => polartickvisibility_on
        procedure :: PolarTickVisibilityOff => polartickvisibility_off
        procedure :: SetAxisTickVisibility => set_axistickvisibility
        procedure :: GetAxisTickVisibility => get_axistickvisibility
        procedure :: AxisTickVisibilityOn => axistickvisibility_on
        procedure :: AxisTickVisibilityOff => axistickvisibility_off
        procedure :: SetAxisMinorTickVisibility => set_axisminortickvisibility
        procedure :: GetAxisMinorTickVisibility => get_axisminortickvisibility
        procedure :: AxisMinorTickVisibilityOn => axisminortickvisibility_on
        procedure :: AxisMinorTickVisibilityOff => axisminortickvisibility_off
        procedure :: SetArcTickVisibility => set_arctickvisibility
        procedure :: GetArcTickVisibility => get_arctickvisibility
        procedure :: ArcTickVisibilityOn => arctickvisibility_on
        procedure :: ArcTickVisibilityOff => arctickvisibility_off
        procedure :: SetArcMinorTickVisibility => set_arcminortickvisibility
        procedure :: GetArcMinorTickVisibility => get_arcminortickvisibility
        procedure :: ArcMinorTickVisibilityOn => arcminortickvisibility_on
        procedure :: ArcMinorTickVisibilityOff => arcminortickvisibility_off
        procedure :: SetRadialAxesVisibility => set_radialaxesvisibility
        procedure :: GetRadialAxesVisibility => get_radialaxesvisibility
        procedure :: RadialAxesVisibilityOn => radialaxesvisibility_on
        procedure :: RadialAxesVisibilityOff => radialaxesvisibility_off
        procedure :: SetRadialTitleVisibility => set_radialtitlevisibility
        procedure :: GetRadialTitleVisibility => get_radialtitlevisibility
        procedure :: RadialTitleVisibilityOn => radialtitlevisibility_on
        procedure :: RadialTitleVisibilityOff => radialtitlevisibility_off
        procedure :: SetPolarArcsVisibility => set_polararcsvisibility
        procedure :: GetPolarArcsVisibility => get_polararcsvisibility
        procedure :: PolarArcsVisibilityOn => polararcsvisibility_on
        procedure :: PolarArcsVisibilityOff => polararcsvisibility_off
        procedure :: SetArcTicksOriginToPolarAxis => set_arcticksorigintopolaraxis
        procedure :: GetArcTicksOriginToPolarAxis => get_arcticksorigintopolaraxis
        procedure :: ArcTicksOriginToPolarAxisOn => arcticksorigintopolaraxis_on
        procedure :: ArcTicksOriginToPolarAxisOff => arcticksorigintopolaraxis_off
        procedure :: SetRadialAxesOriginToPolarAxis => set_radialaxesorigintopolaraxis
        procedure :: GetRadialAxesOriginToPolarAxis => get_radialaxesorigintopolaraxis
        procedure :: RadialAxesOriginToPolarAxisOn => radialaxesorigintopolaraxis_on
        procedure :: RadialAxesOriginToPolarAxisOff => radialaxesorigintopolaraxis_off
        procedure :: SetScreenSize => set_screensize
        procedure :: GetScreenSize => get_screensize
        procedure :: SetPolarLabelOffset => set_polarlabeloffset
        procedure :: GetPolarLabelOffset => get_polarlabeloffset
        procedure :: SetPolarExponentOffset => set_polarexponentoffset
        procedure :: GetPolarExponentOffset => get_polarexponentoffset
        procedure :: SetPolarTitleOffset => set_polartitleoffset
        procedure :: GetPolarTitleOffset => get_polartitleoffset
        procedure :: SetRadialTitleOffset => set_radialtitleoffset
        procedure :: GetRadialTitleOffset => get_radialtitleoffset
        procedure :: SetRadialUnits => set_radialunits
        procedure :: GetRadialUnits => get_radialunits
        procedure :: SetPolarAxisTitleLocation => set_polaraxistitlelocation
        procedure :: GetPolarAxisTitleLocation => get_polaraxistitlelocation
        procedure :: SetRadialAxisTitleLocation => set_radialaxistitlelocation
        procedure :: GetRadialAxisTitleLocation => get_radialaxistitlelocation
        procedure :: SetExponentLocation => set_exponentlocation
        procedure :: GetExponentLocation => get_exponentlocation
        procedure :: SetTickLocation => set_ticklocation
        procedure :: GetTickLocation => get_ticklocation
        procedure :: SetSmallestVisiblePolarAngle => set_smallestvisiblepolarangle
        procedure :: GetSmallestVisiblePolarAngle => get_smallestvisiblepolarangle
        procedure :: SetPolarAxisTitle => set_polaraxistitle
        procedure :: GetPolarAxisTitle => get_polaraxistitle
        procedure :: SetPolarLabelFormat => set_polarlabelformat
        procedure :: GetPolarLabelFormat => get_polarlabelformat
        procedure :: SetRadialAngleFormat => set_radialangleformat
        procedure :: GetRadialAngleFormat => get_radialangleformat
        procedure :: SetPolarAxisProperty => set_polaraxisproperty
        procedure :: GetPolarAxisProperty => get_polaraxisproperty
        procedure :: SetLastRadialAxisProperty => set_lastradialaxisproperty
        procedure :: GetLastRadialAxisProperty => get_lastradialaxisproperty
        procedure :: SetSecondaryRadialAxesProperty => set_secondaryradialaxesproperty
        procedure :: GetSecondaryRadialAxesProperty => get_secondaryradialaxesproperty
        procedure :: SetPolarArcsProperty => set_polararcsproperty
        procedure :: GetPolarArcsProperty => get_polararcsproperty
        procedure :: SetSecondaryPolarArcsProperty => set_secondarypolararcsproperty
        procedure :: GetSecondaryPolarArcsProperty => get_secondarypolararcsproperty
        procedure :: SetPolarAxisTitleTextProperty => set_polaraxistitletextproperty
        procedure :: GetPolarAxisTitleTextProperty => get_polaraxistitletextproperty
        procedure :: SetPolarAxisLabelTextProperty => set_polaraxislabeltextproperty
        procedure :: GetPolarAxisLabelTextProperty => get_polaraxislabeltextproperty
        procedure :: SetLastRadialAxisTextProperty => set_lastradialaxistextproperty
        procedure :: GetLastRadialAxisTextProperty => get_lastradialaxistextproperty
        procedure :: SetSecondaryRadialAxesTextProperty => set_secondaryradialaxestextproperty
        procedure :: GetSecondaryRadialAxesTextProperty => get_secondaryradialaxestextproperty
        procedure :: SetArcMajorTickSize => set_arcmajorticksize
        procedure :: GetArcMajorTickSize => get_arcmajorticksize
        procedure :: SetPolarAxisMajorTickSize => set_polaraxismajorticksize
        procedure :: GetPolarAxisMajorTickSize => get_polaraxismajorticksize
        procedure :: SetLastRadialAxisMajorTickSize => set_lastradialaxismajorticksize
        procedure :: GetLastRadialAxisMajorTickSize => get_lastradialaxismajorticksize
        procedure :: SetPolarAxisTickRatioSize => set_polaraxistickratiosize
        procedure :: GetPolarAxisTickRatioSize => get_polaraxistickratiosize
        procedure :: SetLastAxisTickRatioSize => set_lastaxistickratiosize
        procedure :: GetLastAxisTickRatioSize => get_lastaxistickratiosize
        procedure :: SetArcTickRatioSize => set_arctickratiosize
        procedure :: GetArcTickRatioSize => get_arctickratiosize
        procedure :: SetTickRatioRadiusSize => set_tickratioradiussize
        procedure :: GetTickRatioRadiusSize => get_tickratioradiussize
        procedure :: SetPolarAxisMajorTickThickness => set_polaraxismajortickthickness
        procedure :: GetPolarAxisMajorTickThickness => get_polaraxismajortickthickness
        procedure :: SetLastRadialAxisMajorTickThickness => set_lastradialaxismajortickthickness
        procedure :: GetLastRadialAxisMajorTickThickness => get_lastradialaxismajortickthickness
        procedure :: SetArcMajorTickThickness => set_arcmajortickthickness
        procedure :: GetArcMajorTickThickness => get_arcmajortickthickness
        procedure :: SetPolarAxisTickRatioThickness => set_polaraxistickratiothickness
        procedure :: GetPolarAxisTickRatioThickness => get_polaraxistickratiothickness
        procedure :: SetLastAxisTickRatioThickness => set_lastaxistickratiothickness
        procedure :: GetLastAxisTickRatioThickness => get_lastaxistickratiothickness
        procedure :: SetArcTickRatioThickness => set_arctickratiothickness
        procedure :: GetArcTickRatioThickness => get_arctickratiothickness
        procedure :: SetRatio => set_ratio
        procedure :: GetRatio => get_ratio
    end type

    interface
        function new_c() bind(c, name="vtkPolarAxesActor_New") result(p)
            import c_ptr
            type(c_ptr) :: p
        end function
        subroutine camera_c(p,c) bind(c, name="vtkPolarAxesActor_SetCamera")
            import c_ptr
            type(c_ptr), value :: p,c
        end subroutine
        function get_camera_c(p) bind(c, name="vtkPolarAxesActor_GetCamera") result(c)
            import c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: c
        end function
        subroutine set_pole_c(p,v) bind(c, name="vtkPolarAxesActor_SetPole")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(3)
        end subroutine
        subroutine get_pole_c(p,v) bind(c, name="vtkPolarAxesActor_GetPole")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(3)
        end subroutine
        subroutine set_range_c(p,v) bind(c, name="vtkPolarAxesActor_SetRange")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(in) :: v(2)
        end subroutine
        subroutine get_range_c(p,v) bind(c, name="vtkPolarAxesActor_GetRange")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v(2)
        end subroutine
        subroutine set_minimumradius_c(p,v) bind(c, name="vtkPolarAxesActor_SetMinimumRadius")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_minimumradius_c(p,v) bind(c, name="vtkPolarAxesActor_GetMinimumRadius")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_maximumradius_c(p,v) bind(c, name="vtkPolarAxesActor_SetMaximumRadius")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_maximumradius_c(p,v) bind(c, name="vtkPolarAxesActor_GetMaximumRadius")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_minimumangle_c(p,v) bind(c, name="vtkPolarAxesActor_SetMinimumAngle")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_minimumangle_c(p,v) bind(c, name="vtkPolarAxesActor_GetMinimumAngle")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_maximumangle_c(p,v) bind(c, name="vtkPolarAxesActor_SetMaximumAngle")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_maximumangle_c(p,v) bind(c, name="vtkPolarAxesActor_GetMaximumAngle")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_requestednumberofradialaxes_c(p,v) bind(c, name="vtkPolarAxesActor_SetRequestedNumberOfRadialAxes")
            import c_ptr, c_int64_t
            type(c_ptr), value :: p
            integer(c_int64_t), value :: v
        end subroutine
        subroutine get_requestednumberofradialaxes_c(p,v) bind(c, name="vtkPolarAxesActor_GetRequestedNumberOfRadialAxes")
            import c_ptr, c_int64_t
            type(c_ptr), value :: p
            integer(c_int64_t), intent(out) :: v
        end subroutine
        subroutine set_requestednumberofpolaraxes_c(p,v) bind(c, name="vtkPolarAxesActor_SetRequestedNumberOfPolarAxes")
            import c_ptr, c_int64_t
            type(c_ptr), value :: p
            integer(c_int64_t), value :: v
        end subroutine
        subroutine get_requestednumberofpolaraxes_c(p,v) bind(c, name="vtkPolarAxesActor_GetRequestedNumberOfPolarAxes")
            import c_ptr, c_int64_t
            type(c_ptr), value :: p
            integer(c_int64_t), intent(out) :: v
        end subroutine
        subroutine set_deltarangemajor_c(p,v) bind(c, name="vtkPolarAxesActor_SetDeltaRangeMajor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_deltarangemajor_c(p,v) bind(c, name="vtkPolarAxesActor_GetDeltaRangeMajor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_deltarangeminor_c(p,v) bind(c, name="vtkPolarAxesActor_SetDeltaRangeMinor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_deltarangeminor_c(p,v) bind(c, name="vtkPolarAxesActor_GetDeltaRangeMinor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_requesteddeltarangepolaraxes_c(p,v) bind(c, name="vtkPolarAxesActor_SetRequestedDeltaRangePolarAxes")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_requesteddeltarangepolaraxes_c(p,v) bind(c, name="vtkPolarAxesActor_GetRequestedDeltaRangePolarAxes")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_deltaanglemajor_c(p,v) bind(c, name="vtkPolarAxesActor_SetDeltaAngleMajor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_deltaanglemajor_c(p,v) bind(c, name="vtkPolarAxesActor_GetDeltaAngleMajor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_deltaangleminor_c(p,v) bind(c, name="vtkPolarAxesActor_SetDeltaAngleMinor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_deltaangleminor_c(p,v) bind(c, name="vtkPolarAxesActor_GetDeltaAngleMinor")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_requesteddeltaangleradialaxes_c(p,v) bind(c, name="vtkPolarAxesActor_SetRequestedDeltaAngleRadialAxes")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_requesteddeltaangleradialaxes_c(p,v) bind(c, name="vtkPolarAxesActor_GetRequestedDeltaAngleRadialAxes")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), intent(out) :: v
        end subroutine
        subroutine set_drawradialgridlines_c(p,v) bind(c, name="vtkPolarAxesActor_SetDrawRadialGridlines")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_drawradialgridlines_c(p,v) bind(c, name="vtkPolarAxesActor_GetDrawRadialGridlines")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_drawpolararcsgridlines_c(p,v) bind(c, name="vtkPolarAxesActor_SetDrawPolarArcsGridlines")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_drawpolararcsgridlines_c(p,v) bind(c, name="vtkPolarAxesActor_GetDrawPolarArcsGridlines")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_axistickmatchespolaraxes_c(p,v) bind(c, name="vtkPolarAxesActor_SetAxisTickMatchesPolarAxes")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_axistickmatchespolaraxes_c(p,v) bind(c, name="vtkPolarAxesActor_GetAxisTickMatchesPolarAxes")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_arctickmatchesradialaxes_c(p,v) bind(c, name="vtkPolarAxesActor_SetArcTickMatchesRadialAxes")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_arctickmatchesradialaxes_c(p,v) bind(c, name="vtkPolarAxesActor_GetArcTickMatchesRadialAxes")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_log_c(p,v) bind(c, name="vtkPolarAxesActor_SetLog")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_log_c(p,v) bind(c, name="vtkPolarAxesActor_GetLog")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_polaraxisvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarAxisVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_polaraxisvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarAxisVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_polartitlevisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarTitleVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_polartitlevisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarTitleVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_polarlabelvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarLabelVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_polarlabelvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarLabelVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_polartickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_polartickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_axistickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetAxisTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_axistickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetAxisTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_axisminortickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetAxisMinorTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_axisminortickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetAxisMinorTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_arctickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetArcTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_arctickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetArcTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_arcminortickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetArcMinorTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_arcminortickvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetArcMinorTickVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_radialaxesvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetRadialAxesVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_radialaxesvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetRadialAxesVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_radialtitlevisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetRadialTitleVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_radialtitlevisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetRadialTitleVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_polararcsvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarArcsVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_polararcsvisibility_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarArcsVisibility")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_arcticksorigintopolaraxis_c(p,v) bind(c, name="vtkPolarAxesActor_SetArcTicksOriginToPolarAxis")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_arcticksorigintopolaraxis_c(p,v) bind(c, name="vtkPolarAxesActor_GetArcTicksOriginToPolarAxis")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_radialaxesorigintopolaraxis_c(p,v) bind(c, name="vtkPolarAxesActor_SetRadialAxesOriginToPolarAxis")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_radialaxesorigintopolaraxis_c(p,v) bind(c, name="vtkPolarAxesActor_GetRadialAxesOriginToPolarAxis")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), intent(out) :: v
        end subroutine
        subroutine set_screensize_c(p,v) bind(c, name="vtkPolarAxesActor_SetScreenSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_screensize_c(p,v) bind(c, name="vtkPolarAxesActor_GetScreenSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine
        subroutine set_polarlabeloffset_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarLabelOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_polarlabeloffset_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarLabelOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine
        subroutine set_polarexponentoffset_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarExponentOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_polarexponentoffset_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarExponentOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine
        subroutine set_polartitleoffset_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarTitleOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v(2)
        end subroutine
        subroutine get_polartitleoffset_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarTitleOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v(2)
        end subroutine
        subroutine set_radialtitleoffset_c(p,v) bind(c, name="vtkPolarAxesActor_SetRadialTitleOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v(2)
        end subroutine
        subroutine get_radialtitleoffset_c(p,v) bind(c, name="vtkPolarAxesActor_GetRadialTitleOffset")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v(2)
        end subroutine
        subroutine set_radialunits_c(p,v) bind(c, name="vtkPolarAxesActor_SetRadialUnits")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_radialunits_c(p,v) bind(c, name="vtkPolarAxesActor_GetRadialUnits")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end subroutine
        subroutine set_polaraxistitlelocation_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarAxisTitleLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_polaraxistitlelocation_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarAxisTitleLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end subroutine
        subroutine set_radialaxistitlelocation_c(p,v) bind(c, name="vtkPolarAxesActor_SetRadialAxisTitleLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_radialaxistitlelocation_c(p,v) bind(c, name="vtkPolarAxesActor_GetRadialAxisTitleLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end subroutine
        subroutine set_exponentlocation_c(p,v) bind(c, name="vtkPolarAxesActor_SetExponentLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_exponentlocation_c(p,v) bind(c, name="vtkPolarAxesActor_GetExponentLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end subroutine
        subroutine set_ticklocation_c(p,v) bind(c, name="vtkPolarAxesActor_SetTickLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int), value :: v
        end subroutine
        subroutine get_ticklocation_c(p,v) bind(c, name="vtkPolarAxesActor_GetTickLocation")
            import c_ptr, c_int
            type(c_ptr), value :: p
            integer(c_int) :: v
        end subroutine
        subroutine set_smallestvisiblepolarangle_c(p,v) bind(c, name="vtkPolarAxesActor_SetSmallestVisiblePolarAngle")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine
        subroutine get_smallestvisiblepolarangle_c(p,v) bind(c, name="vtkPolarAxesActor_GetSmallestVisiblePolarAngle")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine
        subroutine set_polaraxistitle_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarAxisTitle")
            import c_ptr, c_char
            type(c_ptr), value :: p
            character(kind=c_char) :: v(*)
        end subroutine
        function get_polaraxistitle_c(p,v,n) bind(c, name="vtkPolarAxesActor_GetPolarAxisTitle") result(length)
            import c_ptr, c_char, c_int
            type(c_ptr), value :: p
            character(kind=c_char) :: v(*)
            integer(c_int), value :: n
            integer(c_int) :: length
        end function
        subroutine set_polarlabelformat_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarLabelFormat")
            import c_ptr, c_char
            type(c_ptr), value :: p
            character(kind=c_char) :: v(*)
        end subroutine
        function get_polarlabelformat_c(p,v,n) bind(c, name="vtkPolarAxesActor_GetPolarLabelFormat") result(length)
            import c_ptr, c_char, c_int
            type(c_ptr), value :: p
            character(kind=c_char) :: v(*)
            integer(c_int), value :: n
            integer(c_int) :: length
        end function
        subroutine set_radialangleformat_c(p,v) bind(c, name="vtkPolarAxesActor_SetRadialAngleFormat")
            import c_ptr, c_char
            type(c_ptr), value :: p
            character(kind=c_char) :: v(*)
        end subroutine
        function get_radialangleformat_c(p,v,n) bind(c, name="vtkPolarAxesActor_GetRadialAngleFormat") result(length)
            import c_ptr, c_char, c_int
            type(c_ptr), value :: p
            character(kind=c_char) :: v(*)
            integer(c_int), value :: n
            integer(c_int) :: length
        end function
        subroutine set_polaraxisproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetPolarAxisProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_polaraxisproperty_c(p) bind(c, name="vtkPolarAxesActor_GetPolarAxisProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_lastradialaxisproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetLastRadialAxisProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_lastradialaxisproperty_c(p) bind(c, name="vtkPolarAxesActor_GetLastRadialAxisProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_secondaryradialaxesproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetSecondaryRadialAxesProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_secondaryradialaxesproperty_c(p) bind(c, name="vtkPolarAxesActor_GetSecondaryRadialAxesProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_polararcsproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetPolarArcsProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_polararcsproperty_c(p) bind(c, name="vtkPolarAxesActor_GetPolarArcsProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_secondarypolararcsproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetSecondaryPolarArcsProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_secondarypolararcsproperty_c(p) bind(c, name="vtkPolarAxesActor_GetSecondaryPolarArcsProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_polaraxistitletextproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetPolarAxisTitleTextProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_polaraxistitletextproperty_c(p) bind(c, name="vtkPolarAxesActor_GetPolarAxisTitleTextProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_polaraxislabeltextproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetPolarAxisLabelTextProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_polaraxislabeltextproperty_c(p) bind(c, name="vtkPolarAxesActor_GetPolarAxisLabelTextProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_lastradialaxistextproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetLastRadialAxisTextProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_lastradialaxistextproperty_c(p) bind(c, name="vtkPolarAxesActor_GetLastRadialAxisTextProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_secondaryradialaxestextproperty_c(p,q) bind(c, name="vtkPolarAxesActor_SetSecondaryRadialAxesTextProperty")
            import :: c_ptr
            type(c_ptr), value :: p,q
        end subroutine
        function get_secondaryradialaxestextproperty_c(p) &
            bind(c, name="vtkPolarAxesActor_GetSecondaryRadialAxesTextProperty") result(q)
            import :: c_ptr
            type(c_ptr), value :: p
            type(c_ptr) :: q
        end function
        subroutine set_arcmajorticksize_c(p,v) bind(c, name="vtkPolarAxesActor_SetArcMajorTickSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_arcmajorticksize_c(p,v) bind(c, name="vtkPolarAxesActor_GetArcMajorTickSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_polaraxismajorticksize_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarAxisMajorTickSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_polaraxismajorticksize_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarAxisMajorTickSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_lastradialaxismajorticksize_c(p,v) bind(c, name="vtkPolarAxesActor_SetLastRadialAxisMajorTickSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_lastradialaxismajorticksize_c(p,v) bind(c, name="vtkPolarAxesActor_GetLastRadialAxisMajorTickSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_polaraxistickratiosize_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarAxisTickRatioSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_polaraxistickratiosize_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarAxisTickRatioSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_lastaxistickratiosize_c(p,v) bind(c, name="vtkPolarAxesActor_SetLastAxisTickRatioSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_lastaxistickratiosize_c(p,v) bind(c, name="vtkPolarAxesActor_GetLastAxisTickRatioSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_arctickratiosize_c(p,v) bind(c, name="vtkPolarAxesActor_SetArcTickRatioSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_arctickratiosize_c(p,v) bind(c, name="vtkPolarAxesActor_GetArcTickRatioSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_tickratioradiussize_c(p,v) bind(c, name="vtkPolarAxesActor_SetTickRatioRadiusSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_tickratioradiussize_c(p,v) bind(c, name="vtkPolarAxesActor_GetTickRatioRadiusSize")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_polaraxismajortickthickness_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarAxisMajorTickThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_polaraxismajortickthickness_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarAxisMajorTickThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_lastradialaxismajortickthickness_c(p,v) bind(c, name="vtkPolarAxesActor_SetLastRadialAxisMajorTickThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_lastradialaxismajortickthickness_c(p,v) bind(c, name="vtkPolarAxesActor_GetLastRadialAxisMajorTickThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_arcmajortickthickness_c(p,v) bind(c, name="vtkPolarAxesActor_SetArcMajorTickThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_arcmajortickthickness_c(p,v) bind(c, name="vtkPolarAxesActor_GetArcMajorTickThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_polaraxistickratiothickness_c(p,v) bind(c, name="vtkPolarAxesActor_SetPolarAxisTickRatioThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_polaraxistickratiothickness_c(p,v) bind(c, name="vtkPolarAxesActor_GetPolarAxisTickRatioThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_lastaxistickratiothickness_c(p,v) bind(c, name="vtkPolarAxesActor_SetLastAxisTickRatioThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_lastaxistickratiothickness_c(p,v) bind(c, name="vtkPolarAxesActor_GetLastAxisTickRatioThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_arctickratiothickness_c(p,v) bind(c, name="vtkPolarAxesActor_SetArcTickRatioThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_arctickratiothickness_c(p,v) bind(c, name="vtkPolarAxesActor_GetArcTickRatioThickness")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine

        subroutine set_ratio_c(p,v) bind(c, name="vtkPolarAxesActor_SetRatio")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double), value :: v
        end subroutine

        subroutine get_ratio_c(p,v) bind(c, name="vtkPolarAxesActor_GetRatio")
            import c_ptr, c_double
            type(c_ptr), value :: p
            real(c_double) :: v
        end subroutine
    end interface

contains

    subroutine make(this)
        class(vtkPolarAxesActor), intent(inout) :: this
        call this%AdoptInternalHandle(new_c())
    end subroutine

    subroutine set_camera(this,camera)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkCamera), intent(in) :: camera
        if (c_associated(this%GetInternalHandle())) &
            call camera_c(this%GetInternalHandle(),camera%GetInternalHandle())
    end subroutine

    subroutine get_camera(this,camera)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkCamera), intent(inout) :: camera
        call camera%Delete()
        if (c_associated(this%GetInternalHandle())) &
            call camera%AdoptInternalHandle(get_camera_c(this%GetInternalHandle()))
    end subroutine

    subroutine set_pole(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(3)
        if (c_associated(this%GetInternalHandle())) &
            call set_pole_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_pole(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(3)
        real(c_double) :: tmp(3)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_pole_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_range(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(2)
        if (c_associated(this%GetInternalHandle())) &
            call set_range_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_range(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_range_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_minimumradius(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_minimumradius_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_minimumradius(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_minimumradius_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_maximumradius(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_maximumradius_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_maximumradius(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_maximumradius_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_minimumangle(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_minimumangle_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_minimumangle(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_minimumangle_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_maximumangle(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v
        if (c_associated(this%GetInternalHandle())) &
            call set_maximumangle_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_maximumangle(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp
        tmp = 0.0_c_double
        if (c_associated(this%GetInternalHandle())) &
            call get_maximumangle_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_requestednumberofradialaxes(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        integer(id), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_requestednumberofradialaxes_c(this%GetInternalHandle(),int(v,c_int64_t))
    end subroutine

    subroutine get_requestednumberofradialaxes(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        integer(id), intent(out) :: v
        integer(c_int64_t) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_requestednumberofradialaxes_c(this%GetInternalHandle(),tmp)
        v = int(tmp,id)
    end subroutine

    subroutine set_requestednumberofpolaraxes(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        integer(id), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_requestednumberofpolaraxes_c(this%GetInternalHandle(),int(v,c_int64_t))
    end subroutine

    subroutine get_requestednumberofpolaraxes(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        integer(id), intent(out) :: v
        integer(c_int64_t) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_requestednumberofpolaraxes_c(this%GetInternalHandle(),tmp)
        v = int(tmp,id)
    end subroutine

    subroutine set_deltarangemajor(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_deltarangemajor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_deltarangemajor(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_deltarangemajor_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_deltarangeminor(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_deltarangeminor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_deltarangeminor(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_deltarangeminor_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_requesteddeltarangepolaraxes(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_requesteddeltarangepolaraxes_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_requesteddeltarangepolaraxes(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_requesteddeltarangepolaraxes_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_deltaanglemajor(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_deltaanglemajor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_deltaanglemajor(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_deltaanglemajor_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_deltaangleminor(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_deltaangleminor_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_deltaangleminor(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_deltaangleminor_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_requesteddeltaangleradialaxes(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_requesteddeltaangleradialaxes_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_requesteddeltaangleradialaxes(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_requesteddeltaangleradialaxes_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_drawradialgridlines(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_drawradialgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_drawradialgridlines(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_drawradialgridlines_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine drawradialgridlines_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetDrawRadialGridlines(.true.)
    end subroutine

    subroutine drawradialgridlines_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetDrawRadialGridlines(.false.)
    end subroutine

    subroutine set_drawpolararcsgridlines(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_drawpolararcsgridlines_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_drawpolararcsgridlines(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_drawpolararcsgridlines_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine drawpolararcsgridlines_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetDrawPolarArcsGridlines(.true.)
    end subroutine

    subroutine drawpolararcsgridlines_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetDrawPolarArcsGridlines(.false.)
    end subroutine

    subroutine set_axistickmatchespolaraxes(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_axistickmatchespolaraxes_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_axistickmatchespolaraxes(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_axistickmatchespolaraxes_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine axistickmatchespolaraxes_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetAxisTickMatchesPolarAxes(.true.)
    end subroutine

    subroutine axistickmatchespolaraxes_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetAxisTickMatchesPolarAxes(.false.)
    end subroutine

    subroutine set_arctickmatchesradialaxes(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_arctickmatchesradialaxes_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_arctickmatchesradialaxes(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_arctickmatchesradialaxes_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine arctickmatchesradialaxes_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetArcTickMatchesRadialAxes(.true.)
    end subroutine

    subroutine arctickmatchesradialaxes_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetArcTickMatchesRadialAxes(.false.)
    end subroutine

    subroutine set_log(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_log_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_log(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_log_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine log_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetLog(.true.)
    end subroutine

    subroutine log_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetLog(.false.)
    end subroutine

    subroutine set_polaraxisvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polaraxisvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_polaraxisvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polaraxisvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine polaraxisvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarAxisVisibility(.true.)
    end subroutine

    subroutine polaraxisvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarAxisVisibility(.false.)
    end subroutine

    subroutine set_polartitlevisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polartitlevisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_polartitlevisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polartitlevisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine polartitlevisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarTitleVisibility(.true.)
    end subroutine

    subroutine polartitlevisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarTitleVisibility(.false.)
    end subroutine

    subroutine set_polarlabelvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polarlabelvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_polarlabelvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polarlabelvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine polarlabelvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarLabelVisibility(.true.)
    end subroutine

    subroutine polarlabelvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarLabelVisibility(.false.)
    end subroutine

    subroutine set_polartickvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polartickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_polartickvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polartickvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine polartickvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarTickVisibility(.true.)
    end subroutine

    subroutine polartickvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarTickVisibility(.false.)
    end subroutine

    subroutine set_axistickvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_axistickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_axistickvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_axistickvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine axistickvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetAxisTickVisibility(.true.)
    end subroutine

    subroutine axistickvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetAxisTickVisibility(.false.)
    end subroutine

    subroutine set_axisminortickvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_axisminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_axisminortickvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_axisminortickvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine axisminortickvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetAxisMinorTickVisibility(.true.)
    end subroutine

    subroutine axisminortickvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetAxisMinorTickVisibility(.false.)
    end subroutine

    subroutine set_arctickvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_arctickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_arctickvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_arctickvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine arctickvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetArcTickVisibility(.true.)
    end subroutine

    subroutine arctickvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetArcTickVisibility(.false.)
    end subroutine

    subroutine set_arcminortickvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_arcminortickvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_arcminortickvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_arcminortickvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine arcminortickvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetArcMinorTickVisibility(.true.)
    end subroutine

    subroutine arcminortickvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetArcMinorTickVisibility(.false.)
    end subroutine

    subroutine set_radialaxesvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_radialaxesvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_radialaxesvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_radialaxesvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine radialaxesvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetRadialAxesVisibility(.true.)
    end subroutine

    subroutine radialaxesvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetRadialAxesVisibility(.false.)
    end subroutine

    subroutine set_radialtitlevisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_radialtitlevisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_radialtitlevisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_radialtitlevisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine radialtitlevisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetRadialTitleVisibility(.true.)
    end subroutine

    subroutine radialtitlevisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetRadialTitleVisibility(.false.)
    end subroutine

    subroutine set_polararcsvisibility(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polararcsvisibility_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_polararcsvisibility(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polararcsvisibility_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine polararcsvisibility_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarArcsVisibility(.true.)
    end subroutine

    subroutine polararcsvisibility_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetPolarArcsVisibility(.false.)
    end subroutine

    subroutine set_arcticksorigintopolaraxis(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_arcticksorigintopolaraxis_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_arcticksorigintopolaraxis(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_arcticksorigintopolaraxis_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine arcticksorigintopolaraxis_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetArcTicksOriginToPolarAxis(.true.)
    end subroutine

    subroutine arcticksorigintopolaraxis_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetArcTicksOriginToPolarAxis(.false.)
    end subroutine

    subroutine set_radialaxesorigintopolaraxis(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_radialaxesorigintopolaraxis_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_radialaxesorigintopolaraxis(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_radialaxesorigintopolaraxis_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine radialaxesorigintopolaraxis_on(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetRadialAxesOriginToPolarAxis(.true.)
    end subroutine

    subroutine radialaxesorigintopolaraxis_off(this)
        class(vtkPolarAxesActor), intent(inout) :: this

        call this%SetRadialAxesOriginToPolarAxis(.false.)
    end subroutine

    subroutine set_screensize(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_screensize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_screensize(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_screensize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_polarlabeloffset(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polarlabeloffset_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_polarlabeloffset(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polarlabeloffset_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_polarexponentoffset(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polarexponentoffset_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_polarexponentoffset(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polarexponentoffset_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_polartitleoffset(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(2)

        if (c_associated(this%GetInternalHandle())) &
            call set_polartitleoffset_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_polartitleoffset(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polartitleoffset_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_radialtitleoffset(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v(2)

        if (c_associated(this%GetInternalHandle())) &
            call set_radialtitleoffset_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_radialtitleoffset(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v(2)
        real(c_double) :: tmp(2)

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_radialtitleoffset_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_radialunits(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        logical, intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_radialunits_c(this%GetInternalHandle(),merge(1_c_int,0_c_int,v))
    end subroutine

    subroutine get_radialunits(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        logical, intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_radialunits_c(this%GetInternalHandle(),tmp)
        v = tmp /= 0_c_int
    end subroutine

    subroutine set_polaraxistitlelocation(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polaraxistitlelocation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    subroutine get_polaraxistitlelocation(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polaraxistitlelocation_c(this%GetInternalHandle(),tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine set_radialaxistitlelocation(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_radialaxistitlelocation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    subroutine get_radialaxistitlelocation(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_radialaxistitlelocation_c(this%GetInternalHandle(),tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine set_exponentlocation(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_exponentlocation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    subroutine get_exponentlocation(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_exponentlocation_c(this%GetInternalHandle(),tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine set_ticklocation(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        integer(ip), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_ticklocation_c(this%GetInternalHandle(),int(v,c_int))
    end subroutine

    subroutine get_ticklocation(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        integer(ip), intent(out) :: v
        integer(c_int) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_ticklocation_c(this%GetInternalHandle(),tmp)
        v = int(tmp,ip)
    end subroutine

    subroutine set_smallestvisiblepolarangle(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_smallestvisiblepolarangle_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_smallestvisiblepolarangle(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_smallestvisiblepolarangle_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_polaraxistitle(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        character(len=*), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polaraxistitle_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_polaraxistitle(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        character(len=:), allocatable, intent(out) :: v
        character(kind=c_char) :: dummy(1)
        character(kind=c_char), allocatable :: buf(:)
        integer(c_int) :: n, copied
        integer :: j

        v = ''
        if (.not. c_associated(this%GetInternalHandle())) return
        n = get_polaraxistitle_c(this%GetInternalHandle(),dummy,0_c_int)
        if (n <= 0) return
        allocate(buf(n+1))
        copied = get_polaraxistitle_c(this%GetInternalHandle(),buf,n+1_c_int)
        deallocate(v)
        allocate(character(len=min(n,max(0_c_int,copied))) :: v)
        do j = 1, len(v)
            v(j:j) = buf(j)
        end do
    end subroutine

    subroutine set_polarlabelformat(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        character(len=*), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polarlabelformat_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_polarlabelformat(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        character(len=:), allocatable, intent(out) :: v
        character(kind=c_char) :: dummy(1)
        character(kind=c_char), allocatable :: buf(:)
        integer(c_int) :: n, copied
        integer :: j

        v = ''
        if (.not. c_associated(this%GetInternalHandle())) return
        n = get_polarlabelformat_c(this%GetInternalHandle(),dummy,0_c_int)
        if (n <= 0) return
        allocate(buf(n+1))
        copied = get_polarlabelformat_c(this%GetInternalHandle(),buf,n+1_c_int)
        deallocate(v)
        allocate(character(len=min(n,max(0_c_int,copied))) :: v)
        do j = 1, len(v)
            v(j:j) = buf(j)
        end do
    end subroutine

    subroutine set_radialangleformat(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        character(len=*), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_radialangleformat_c(this%GetInternalHandle(),trim(v)//c_null_char)
    end subroutine

    subroutine get_radialangleformat(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        character(len=:), allocatable, intent(out) :: v
        character(kind=c_char) :: dummy(1)
        character(kind=c_char), allocatable :: buf(:)
        integer(c_int) :: n, copied
        integer :: j

        v = ''
        if (.not. c_associated(this%GetInternalHandle())) return
        n = get_radialangleformat_c(this%GetInternalHandle(),dummy,0_c_int)
        if (n <= 0) return
        allocate(buf(n+1))
        copied = get_radialangleformat_c(this%GetInternalHandle(),buf,n+1_c_int)
        deallocate(v)
        allocate(character(len=min(n,max(0_c_int,copied))) :: v)
        do j = 1, len(v)
            v(j:j) = buf(j)
        end do
    end subroutine


    subroutine set_polaraxisproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_polaraxisproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_polaraxisproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_polaraxisproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine

    subroutine set_lastradialaxisproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_lastradialaxisproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_lastradialaxisproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_lastradialaxisproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine

    subroutine set_secondaryradialaxesproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_secondaryradialaxesproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_secondaryradialaxesproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_secondaryradialaxesproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine

    subroutine set_polararcsproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_polararcsproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_polararcsproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_polararcsproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine

    subroutine set_secondarypolararcsproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_secondarypolararcsproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_secondarypolararcsproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_secondarypolararcsproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine

    subroutine set_polaraxistitletextproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkTextProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_polaraxistitletextproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_polaraxistitletextproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkTextProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_polaraxistitletextproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine

    subroutine set_polaraxislabeltextproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkTextProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_polaraxislabeltextproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_polaraxislabeltextproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkTextProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_polaraxislabeltextproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine

    subroutine set_lastradialaxistextproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkTextProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_lastradialaxistextproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_lastradialaxistextproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkTextProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_lastradialaxistextproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine

    subroutine set_secondaryradialaxestextproperty(this,prop)
        class(vtkPolarAxesActor), intent(inout) :: this
        type(vtkTextProperty), intent(in) :: prop

        if (c_associated(this%GetInternalHandle()) .and. c_associated(prop%GetInternalHandle())) &
            call set_secondaryradialaxestextproperty_c(this%GetInternalHandle(),prop%GetInternalHandle())
    end subroutine

    subroutine get_secondaryradialaxestextproperty(this,prop)
        class(vtkPolarAxesActor), intent(in) :: this
        type(vtkTextProperty), intent(inout) :: prop
        type(c_ptr) :: q

        q = c_null_ptr
        if (c_associated(this%GetInternalHandle())) q = get_secondaryradialaxestextproperty_c(this%GetInternalHandle())
        call prop%Delete()
        if (c_associated(q)) call prop%AdoptInternalHandle(q)
    end subroutine
    subroutine set_arcmajorticksize(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_arcmajorticksize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_arcmajorticksize(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_arcmajorticksize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_polaraxismajorticksize(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polaraxismajorticksize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_polaraxismajorticksize(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polaraxismajorticksize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_lastradialaxismajorticksize(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_lastradialaxismajorticksize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_lastradialaxismajorticksize(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_lastradialaxismajorticksize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_polaraxistickratiosize(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polaraxistickratiosize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_polaraxistickratiosize(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polaraxistickratiosize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_lastaxistickratiosize(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_lastaxistickratiosize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_lastaxistickratiosize(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_lastaxistickratiosize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_arctickratiosize(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_arctickratiosize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_arctickratiosize(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_arctickratiosize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_tickratioradiussize(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_tickratioradiussize_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_tickratioradiussize(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_tickratioradiussize_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_polaraxismajortickthickness(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polaraxismajortickthickness_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_polaraxismajortickthickness(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polaraxismajortickthickness_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_lastradialaxismajortickthickness(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_lastradialaxismajortickthickness_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_lastradialaxismajortickthickness(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_lastradialaxismajortickthickness_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_arcmajortickthickness(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_arcmajortickthickness_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_arcmajortickthickness(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_arcmajortickthickness_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_polaraxistickratiothickness(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_polaraxistickratiothickness_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_polaraxistickratiothickness(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_polaraxistickratiothickness_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_lastaxistickratiothickness(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_lastaxistickratiothickness_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_lastaxistickratiothickness(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_lastaxistickratiothickness_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_arctickratiothickness(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_arctickratiothickness_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_arctickratiothickness(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_arctickratiothickness_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

    subroutine set_ratio(this,v)
        class(vtkPolarAxesActor), intent(inout) :: this
        real(rp), intent(in) :: v

        if (c_associated(this%GetInternalHandle())) &
            call set_ratio_c(this%GetInternalHandle(),real(v,c_double))
    end subroutine

    subroutine get_ratio(this,v)
        class(vtkPolarAxesActor), intent(in) :: this
        real(rp), intent(out) :: v
        real(c_double) :: tmp

        tmp = 0
        if (c_associated(this%GetInternalHandle())) &
            call get_ratio_c(this%GetInternalHandle(),tmp)
        v = real(tmp,rp)
    end subroutine

end module vtkPolarAxesActor_m
