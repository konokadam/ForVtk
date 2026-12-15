program test_pick
    use clicks_m, only: run_clicks
    use vtk_precision_m, only: rp, ip, id
    use vtkCellType_m, only: VTK_TRIANGLE
    use vtkPoints_m, only: vtkPoints
    use vtkPolyData_m, only: vtkPolyData
    use vtkPolyDataMapper_m, only: vtkPolyDataMapper
    use vtkActor_m, only: vtkActor
    use vtkRenderer_m, only: vtkRenderer
    use vtkCamera_m, only: vtkCamera
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkPointPicker_m, only: vtkPointPicker
    use vtkCellPicker_m, only: vtkCellPicker
    implicit none

    type(vtkPoints) :: points
    type(vtkPolyData) :: mesh
    type(vtkPolyDataMapper) :: mapper
    type(vtkActor) :: actor
    type(vtkRenderer) :: renderer
    type(vtkCamera) :: camera
    type(vtkRenderWindow) :: window
    type(vtkPointPicker) :: point_picker
    type(vtkCellPicker) :: cell_picker
    character(16) :: mode

    call get_command_argument(1,mode)
    if (mode == "clicks" .or. mode == "show" .or. mode == "fields" .or. mode == "overlay") then
        call run_clicks(mode == "show",mode /= "clicks",mode == "overlay" .or. mode == "show")
        stop
    end if
    call setup_scene()
    select case (mode)
    case ('point')
        call point_picker%New()
        call point_picker%SetTolerance(0.001_rp)
        call check(100,100,0_id)
        call check(300,300,2_id)
        call check(25,25,-1_id)
        call check(100,100,0_id)
        call point_picker%Delete()
    case ('cell')
        call cell_picker%New()
        call cell_picker%SetTolerance(0.001_rp)
        call check(250,150,0_id)
        call check(150,250,1_id)
        call check(25,25,-1_id)
        call check(250,150,0_id)
        call cell_picker%Delete()
    case default
        error stop 'mode'
    end select

    call camera%Delete()
    call window%Delete()
    call renderer%Delete()
    call actor%Delete()
    call mapper%Delete()
    call mesh%Delete()
    call points%Delete()
    print *, 'PICK01_PASS ',trim(mode),' hits=3 miss=1 recovery=1'
contains
    subroutine setup_scene()
        real(rp), parameter :: vertices(3,4) = reshape([ &
            -1._rp,-1._rp,0._rp,  1._rp,-1._rp,0._rp, &
             1._rp, 1._rp,0._rp, -1._rp, 1._rp,0._rp], [3,4])
        integer(id) :: i

        call points%New()
        do i = 1_id, 4_id
            if (points%InsertNextPoint(vertices(:,i)) /= i-1_id) error stop 'vertex'
        end do
        call mesh%New()
        call mesh%SetPoints(points)
        if (mesh%InsertNextCell(VTK_TRIANGLE,[0_id,1_id,2_id]) /= 0_id) error stop 'triangle 0'
        if (mesh%InsertNextCell(VTK_TRIANGLE,[0_id,2_id,3_id]) /= 1_id) error stop 'triangle 1'
        call mapper%New()
        call mapper%SetInputData(mesh)
        call actor%New()
        call actor%SetMapper(mapper)
        call renderer%New()
        call renderer%AddActor(actor)
        call window%New()
        call window%SetOffScreenRendering(.true.)
        call window%SetSize(400_ip,400_ip)
        call window%AddRenderer(renderer)
        call renderer%GetActiveCamera(camera)
        call camera%SetPosition([0._rp,0._rp,10._rp])
        call camera%SetFocalPoint([0._rp,0._rp,0._rp])
        call camera%ParallelProjectionOn()
        call camera%SetParallelScale(2._rp)
        call renderer%ResetCameraClippingRange()
        call window%Render()
    end subroutine

    subroutine check(px,py,expected)
        integer, intent(in) :: px,py
        integer(id), intent(in) :: expected
        integer(ip) :: hit
        integer(id) :: actual
        real(rp) :: x,y,xyz(3),world(3)

        x = real(px,rp)
        y = real(py,rp)
        if (mode == 'point') then
            hit = point_picker%Pick(x,y,0._rp,renderer)
            actual = point_picker%GetPointId()
            if (hit == 1_ip) call point_picker%GetPickPosition(xyz)
        else
            hit = cell_picker%Pick(x,y,0._rp,renderer)
            actual = cell_picker%GetCellId()
            if (hit == 1_ip) call cell_picker%GetPickPosition(xyz)
        end if
        print *, trim(mode),px,py,' hit=',hit,' id=',actual
        if (hit /= merge(1_ip,0_ip,expected >= 0_id)) error stop 'hit flag'
        if (actual /= expected) error stop 'wrong id'
        if (hit == 0_ip) return
        world = [(x-200)/100,(y-200)/100,0._rp]
        if (.not. all(abs(xyz-world) < 1.e-6_rp)) error stop 'world position'
    end subroutine
end program
