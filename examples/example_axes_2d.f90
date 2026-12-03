program example_axes_2d
    use vtk_precision_m, only: rp, ip
    use vtkAxisActor2D_m, only: vtkAxisActor2D
    use vtkTextProperty_m, only: vtkTextProperty
    use vtkRenderer_m, only: vtkRenderer
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
    implicit none

    type(vtkAxisActor2D) :: x_axis, y_axis, y_heading
    type(vtkTextProperty) :: y_title
    type(vtkRenderer) :: renderer
    type(vtkRenderWindow) :: window
    type(vtkRenderWindowInteractor) :: interactor

    call renderer%New()
    call renderer%SetBackground(0.12_rp, 0.16_rp, 0.22_rp)

    ! Normalized viewport endpoints; tick marks face outward.
    call configure_axis(x_axis, [0.20_rp, 0.25_rp], [0.85_rp, 0.25_rp], &
        [0._rp, 100._rp], 11_ip, 'Distance (m)')
    call configure_axis(y_axis, [0.20_rp, 0.80_rp], [0.20_rp, 0.25_rp], &
        [50._rp, 0._rp], 6_ip, 'Height (m)')
    ! Use a separate title-only axis to control the heading position.
    ! The native axis computes its title offset from text dimensions.
    call y_axis%TitleVisibilityOff()
    call y_axis%SetTickOffset(6_ip)
    call configure_axis(y_heading, [0.09_rp, 0.80_rp], [0.09_rp, 0.25_rp], &
        [50._rp, 0._rp], 6_ip, 'Height (m)')
    call y_heading%AxisVisibilityOff()
    call y_heading%TickVisibilityOff()
    call y_heading%LabelVisibilityOff()
    call y_heading%GetTitleTextProperty(y_title)
    call y_title%SetOrientation(90._rp)
    call y_title%Delete()

    call renderer%AddActor2D(x_axis)
    call renderer%AddActor2D(y_axis)
    call renderer%AddActor2D(y_heading)

    call window%New()
    call window%SetSize(1200, 750)
    call window%SetWindowName('ForVtk: 2D axes and tick spacing')
    call window%AddRenderer(renderer)
    call interactor%New()
    call interactor%SetRenderWindow(window)
    call interactor%Initialize()
    call window%Render()
    print *, 'AXES_2D_RENDER_RETURNED'
    call interactor%Start()

    call interactor%Delete()
    call window%Delete()
    call renderer%Delete()
    call x_axis%Delete()
    call y_axis%Delete()
    call y_heading%Delete()
    print *, 'AXES_2D_EXAMPLE_COMPLETED'

contains

    subroutine configure_axis(axis, p1, p2, limits, nlabels, heading)
        type(vtkAxisActor2D), intent(inout) :: axis
        real(rp), intent(in) :: p1(2), p2(2), limits(2)
        integer(ip), intent(in) :: nlabels
        character(*), intent(in) :: heading
        type(vtkTextProperty) :: prop

        call axis%New()
        call axis%SetPoint1(p1)
        call axis%SetPoint2(p2)
        call axis%SetRange(limits)
        call axis%AdjustLabelsOff()
        call axis%SnapLabelsToGridOff()
        call axis%SetNumberOfLabels(nlabels)
        call axis%SetNumberOfMinorTicks(4_ip)
        call axis%SetTickLength(10_ip)
        call axis%SetMinorTickLength(5_ip)
        call axis%SetTickOffset(6_ip)
        call axis%SetTitle(heading)
        call axis%SetLabelFormat('{:.0f}')
        call axis%SetTitlePosition(0.5_rp)
        call axis%UseFontSizeFromPropertyOn()
        call axis%AxisVisibilityOn()
        call axis%TickVisibilityOn()
        call axis%LabelVisibilityOn()
        call axis%TitleVisibilityOn()

        call axis%GetTitleTextProperty(prop)
        call prop%SetColor([1._rp, 1._rp, 1._rp])
        call prop%SetFontSize(20_ip)
        call prop%ItalicOff()
        call prop%BoldOn()
        call prop%Delete()

        call axis%GetLabelTextProperty(prop)
        call prop%SetColor([0.9_rp, 0.9_rp, 0.9_rp])
        call prop%SetFontSize(16_ip)
        call prop%ItalicOff()
        call prop%Delete()
    end subroutine configure_axis
end program example_axes_2d
