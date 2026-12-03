program test_cube_axes_modes
    use vtkCubeAxesActor_m
    use vtk_precision_m, only: ip
    implicit none
    type(vtkCubeAxesActor) :: axes

    call axes%New()
    if (axes%GetFlyMode() /= VTK_FLY_CLOSEST_TRIAD) stop 1
    call axes%SetFlyMode(VTK_FLY_OUTER_EDGES)
    if (axes%GetFlyMode() /= VTK_FLY_OUTER_EDGES) stop 2
    call axes%SetFlyMode(VTK_FLY_CLOSEST_TRIAD)
    if (axes%GetFlyMode() /= VTK_FLY_CLOSEST_TRIAD) stop 2
    call axes%SetFlyMode(VTK_FLY_FURTHEST_TRIAD)
    if (axes%GetFlyMode() /= VTK_FLY_FURTHEST_TRIAD) stop 2
    call axes%SetFlyMode(VTK_FLY_STATIC_TRIAD)
    if (axes%GetFlyMode() /= VTK_FLY_STATIC_TRIAD) stop 2
    call axes%SetFlyMode(VTK_FLY_STATIC_EDGES)
    if (axes%GetFlyMode() /= VTK_FLY_STATIC_EDGES) stop 2
    call axes%SetFlyModeToStaticEdges()
    if (axes%GetFlyMode() /= VTK_FLY_STATIC_EDGES) stop 3
    call axes%SetFlyModeToStaticTriad()
    if (axes%GetFlyMode() /= VTK_FLY_STATIC_TRIAD) stop 3
    call axes%SetFlyModeToFurthestTriad()
    if (axes%GetFlyMode() /= VTK_FLY_FURTHEST_TRIAD) stop 3
    call axes%SetFlyModeToClosestTriad()
    if (axes%GetFlyMode() /= VTK_FLY_CLOSEST_TRIAD) stop 3
    call axes%SetFlyModeToOuterEdges()
    if (axes%GetFlyMode() /= VTK_FLY_OUTER_EDGES) stop 3
    if (axes%GetTickLocation() /= VTK_TICKS_INSIDE) stop 1
    call axes%SetTickLocation(VTK_TICKS_INSIDE)
    if (axes%GetTickLocation() /= VTK_TICKS_INSIDE) stop 2
    call axes%SetTickLocation(VTK_TICKS_OUTSIDE)
    if (axes%GetTickLocation() /= VTK_TICKS_OUTSIDE) stop 2
    call axes%SetTickLocation(VTK_TICKS_BOTH)
    if (axes%GetTickLocation() /= VTK_TICKS_BOTH) stop 2
    call axes%SetTickLocationToBoth()
    if (axes%GetTickLocation() /= VTK_TICKS_BOTH) stop 3
    call axes%SetTickLocationToOutside()
    if (axes%GetTickLocation() /= VTK_TICKS_OUTSIDE) stop 3
    call axes%SetTickLocationToInside()
    if (axes%GetTickLocation() /= VTK_TICKS_INSIDE) stop 3
    if (axes%GetGridLineLocation() /= VTK_GRID_LINES_ALL) stop 1
    call axes%SetGridLineLocation(VTK_GRID_LINES_ALL)
    if (axes%GetGridLineLocation() /= VTK_GRID_LINES_ALL) stop 2
    call axes%SetGridLineLocation(VTK_GRID_LINES_CLOSEST)
    if (axes%GetGridLineLocation() /= VTK_GRID_LINES_CLOSEST) stop 2
    call axes%SetGridLineLocation(VTK_GRID_LINES_FURTHEST)
    if (axes%GetGridLineLocation() /= VTK_GRID_LINES_FURTHEST) stop 2
    call axes%Delete()
    print *, "CUBE_AXES_MODES_PASS"
end program
