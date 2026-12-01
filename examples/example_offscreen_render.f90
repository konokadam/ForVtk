program example_offscreen_render
    use vtk_precision_m, only: rp, vtk_id_kind => id
    use vtkPoints_m, only: vtkPoints
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkDataSetMapper_m, only: vtkDataSetMapper
    use vtkActor_m, only: vtkActor
    use vtkProperty_m, only: vtkProperty, VTK_POINTS, VTK_WIREFRAME, VTK_SURFACE
    use vtkRenderer_m, only: vtkRenderer
    use vtkRenderWindow_m, only: vtkRenderWindow
    implicit none
    type(vtkPoints) :: points
    type(vtkUnstructuredGrid) :: grid
    type(vtkDataSetMapper) :: mapper
    type(vtkActor) :: actor
    type(vtkProperty) :: property
    type(vtkRenderer) :: renderer
    type(vtkRenderWindow) :: window
    integer :: mode
    integer :: passed
    integer(vtk_id_kind) :: idx
    passed = 0
    call points%New()
    idx = points%InsertNextPoint([0.0e0_rp, 0.0e0_rp, 0.0e0_rp])
    call check(idx == 0, 'Point ID 0')
    idx = points%InsertNextPoint([1.0e0_rp, 0.0e0_rp, 0.0e0_rp])
    call check(idx == 1, 'Point ID 1')
    idx = points%InsertNextPoint([0.0e0_rp, 1.0e0_rp, 0.0e0_rp])
    call check(idx == 2, 'Point ID 2')
    call grid%New()
    call grid%SetPoints(points)
    idx = grid%ForVtkInsertNextTriangle(0_vtk_id_kind, 1_vtk_id_kind, 2_vtk_id_kind)
    call check(grid%GetNumberOfCells() == 1, 'Triangle grid')
    call mapper%New()
    call mapper%SetInputData(grid)
    call check(mapper%ForVtkGetInputNumberOfPoints() == 3, 'Mapper input')
    call actor%New()
    call actor%SetMapper(mapper)
    call check(actor%ForVtkHasMapper(), 'Actor mapper')
    call actor%GetProperty(property)
    call renderer%New()
    call window%New()
    call renderer%AddActor(actor)
    call window%AddRenderer(renderer)
    call window%SetOffScreenRendering(.true.)
    call check(renderer%ForVtkGetActorCount() == 1, 'Renderer actor count')
    call check(window%ForVtkGetRendererCount() == 1, 'Window renderer count')
    do mode = 1, 4
        select case (mode)
        case (1)
            call property%SetRepresentationToSurface()
            call property%SetEdgeVisibility(.false.)
            call check(property%GetRepresentation() == VTK_SURFACE, 'Surface property')
        case (2)
            call property%SetRepresentationToWireframe()
            call property%SetEdgeVisibility(.false.)
            call check(property%GetRepresentation() == VTK_WIREFRAME, 'Wireframe property')
        case (3)
            call property%SetRepresentationToSurface()
            call property%SetEdgeVisibility(.true.)
            call check(property%GetRepresentation() == VTK_SURFACE .and. property%GetEdgeVisibility(), &
                'Surface with Edges property')
        case (4)
            call property%SetRepresentationToPoints()
            call property%SetEdgeVisibility(.false.)
            call check(property%GetRepresentation() == VTK_POINTS, 'Points property')
        end select
        print *, 'BEGIN Render mode ', mode
        flush(6)
        call window%Render()
        print *, 'PASS Render mode ', mode
        flush(6)
        passed = passed + 1
    end do
    call window%Delete()
    call renderer%Delete()
    call property%Delete()
    call actor%Delete()
    call mapper%Delete()
    call grid%Delete()
    call points%Delete()
    if (passed /= 16) then
        print *, 'FAIL check count: ', passed, ' expected 16'
        error stop 1
    end if
    print *, 'Offscreen rendering checks completed successfully.'
contains
    subroutine check(ok, label)
        logical, intent(in) :: ok
        character(*), intent(in) :: label
        if (.not. ok) then
            print *, 'FAIL ', label
            error stop 1
        end if
        passed = passed + 1
        print *, 'PASS ', label
    end subroutine
end program
