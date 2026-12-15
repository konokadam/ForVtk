module clicks_m
    use iso_c_binding, only: c_int, c_ptr, c_associated
    use vtk_precision_m, only: rp, ip, id
    use vtkCellType_m, only: VTK_TRIANGLE
    use vtkPoints_m, only: vtkPoints
    use vtkPolyData_m, only: vtkPolyData
    use vtkPolyDataMapper_m, only: vtkPolyDataMapper
    use vtkActor_m, only: vtkActor
    use vtkProperty_m, only: vtkProperty
    use vtkRenderer_m, only: vtkRenderer
    use vtkCamera_m, only: vtkCamera
    use vtkRenderWindow_m, only: vtkRenderWindow
    use vtkCellPicker_m, only: vtkCellPicker
    use ForVtkMouseInteractor_m, only: ForVtkMouseInteractor
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkDataArray_m, only: vtkDataArray
    use vtkPointPicker_m, only: vtkPointPicker
    use vtkTextActor_m, only: vtkTextActor
    use vtkTextProperty_m, only: vtkTextProperty
    use iso_c_binding, only: c_char,c_null_char
    implicit none
    private
    public :: run_clicks
    type(vtkRenderer) :: scene
    type(vtkRenderWindow) :: win
    type(vtkActor) :: actors(2), selected
    type(vtkCellPicker) :: picker
    integer :: calls=0, chosen=-1
    logical :: interactive, fields, valid
    type(vtkPolyData) :: surfaces(2)
    real(rp) :: temp, pressure, pos_sample(3)
    type(vtkTextActor) :: heading,details
    logical :: overlay
    interface
        function probe(p,w,s) bind(c,name="fv_overlay_probe") result(n)
            import c_ptr,c_char,c_int
            type(c_ptr), value :: p,w
            character(kind=c_char), intent(in) :: s(*)
            integer(c_int) :: n
        end function
    end interface
contains
    subroutine make_label(label,y,size_px,rgb)
        type(vtkTextActor), intent(inout) :: label
        integer(ip), intent(in) :: y,size_px
        real(rp), intent(in) :: rgb(3)
        type(vtkTextProperty) :: style

        call label%New()
        call label%SetDisplayPosition(18_ip,y)
        call label%GetTextProperty(style)
        call style%SetFontSize(size_px)
        call style%SetColor(rgb)
        call style%SetFontFamilyToArial()
        call style%Delete()
        call label%ForVtkAddToRenderer(scene)
    end subroutine

    subroutine update_panel()
        character(100) :: title,coords,values
        real(rp) :: pos(3)
        if (.not.valid) then
            call heading%SetInput('Select a triangle')
            call details%SetInput('')
            return
        end if
        call picker%GetPickPosition(pos)
        write(title,'(a,i0,a,i0)') 'Actor ',chosen,'    /    Cell ',picker%GetCellId()
        write(coords,'(a,f7.3,a,f7.3,a,f7.3)') 'X ',pos(1),'   Y ',pos(2),'   Z ',pos(3)
        write(values,'(a,f7.3,a,f7.3,a)') 'T = ',temp,' K     P = ',pressure,' kPa'
        call heading%SetInput(trim(title))
        call details%SetInput(trim(coords)//new_line('a')//trim(values))
    end subroutine

    subroutine verify_panel()
        character(100) :: line
        character(200) :: expected
        integer(c_int) :: pixels
        expected=''
        if (valid) then
            write(line,'(a,f7.3,a,f7.3,a,f7.3)') 'X ',pos_sample(1),'   Y ',pos_sample(2),'   Z ',pos_sample(3)
            expected=trim(line)//new_line('a')
            select case (calls)
            case (1,4)
                expected=trim(expected)//'T = 290.000 K     P = 110.000 kPa'
            case (2)
                expected=trim(expected)//'T = 310.000 K     P = 120.000 kPa'
            case (5)
                expected=trim(expected)//'T = 291.000 K     P = 110.000 kPa'
            end select
        end if
        pixels=probe(details%GetInternalHandle(),win%GetInternalHandle(),trim(expected)//c_null_char)
        print *, 'overlay pixels=',pixels
        if (pixels<0) error stop 'overlay text or capture'
        if (valid .and. pixels<100) error stop 'missing overlay'
        if (.not.valid .and. pixels/=0) error stop 'stale overlay'
    end subroutine

    subroutine paint(k,active)
        integer, intent(in) :: k
        logical, intent(in) :: active
        type(vtkProperty) :: prop
        call actors(k)%GetProperty(prop)
        call prop%LightingOff()
        if (active) then
            call prop%SetColor([1._rp,0.78_rp,0.1_rp])
        else if (k==1) then
            call prop%SetColor([0.15_rp,0.55_rp,0.95_rp])
        else
            call prop%SetColor([0.12_rp,0.76_rp,0.55_rp])
        end if
        call prop%Delete()
    end subroutine

    subroutine make_triangle(k,x)
        integer, intent(in) :: k
        real(rp), intent(in) :: x
        type(vtkPoints) :: pts
        type(vtkPolyDataMapper) :: mapper

        call pts%New()
        if (pts%InsertNextPoint([x-0.7_rp,-0.8_rp,0._rp]) /= 0_id) error stop 'p0'
        if (pts%InsertNextPoint([x+0.7_rp,-0.8_rp,0._rp]) /= 1_id) error stop 'p1'
        if (pts%InsertNextPoint([x,0.8_rp,0._rp]) /= 2_id) error stop 'p2'
        call surfaces(k)%New()
        call surfaces(k)%SetPoints(pts)
        if (surfaces(k)%InsertNextCell(VTK_TRIANGLE,[0_id,1_id,2_id]) /= 0_id) error stop 'cell'
        if (fields) call add_fields(k,pts)
        call mapper%New()
        call mapper%SetInputData(surfaces(k))
        call actors(k)%New()
        call actors(k)%SetMapper(mapper)
        call paint(k,.false.)
        call scene%AddActor(actors(k))
        call mapper%Delete()
        call pts%Delete()
    end subroutine

    subroutine add_fields(k,pts)
        integer, intent(in) :: k
        type(vtkPoints), intent(in) :: pts
        type(vtkDoubleArray) :: a,b
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        integer(id) :: i
        real(rp) :: xyz(3),value
        logical :: ok

        call a%New()
        call a%SetName('Temperature')
        call a%SetNumberOfComponents(1_ip)
        do i=0_id,2_id
            call pts%GetPoint(i,xyz,ok)
            if (.not.ok) error stop 'vertex position'
            value = 300._rp + 10*xyz(1) + 5*xyz(2)
            if (a%InsertNextTuple([value])/=i) error stop 'temperature tuple'
        end do
        call surfaces(k)%GetPointData(pd)
        if (pd%AddArray(a)<0) error stop 'point data'
        call b%New()
        call b%SetName('Pressure')
        call b%SetNumberOfComponents(1_ip)
        if (b%InsertNextTuple([100._rp+10*k])/=0_id) error stop 'pressure tuple'
        call surfaces(k)%GetCellData(cd)
        if (cd%AddArray(b)<0) error stop 'cell data'
        call pd%Delete()
        call cd%Delete()
        call a%Delete()
        call b%Delete()
    end subroutine

    subroutine sample(k,cell)
        integer, intent(in) :: k
        integer(id), intent(in) :: cell
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDataArray) :: a,b
        integer(id), allocatable :: ids(:)
        real(rp) :: pc(3),weights(3),xyz(3)
        integer :: j

        call surfaces(k)%GetCellPointIds(cell,ids)
        if (size(ids)/=3) error stop 'expected triangle'
        call picker%GetPCoords(pc)
        call picker%GetPickPosition(xyz)
        ! Linear VTK triangle only. Use the connectivity order.
        weights = [1._rp-pc(1)-pc(2),pc(1),pc(2)]
        call surfaces(k)%GetPointData(pd)
        call surfaces(k)%GetCellData(cd)
        call pd%GetArray('Temperature',a)
        call cd%GetArray('Pressure',b)
        if (a%GetNumberOfTuples()/=3 .or. b%GetNumberOfTuples()/=1) error stop 'field size'
        temp = 0._rp
        do j=1,3
            temp = temp + weights(j)*a%GetComponent(ids(j),0_ip)
        end do
        pressure = b%GetComponent(cell,0_ip)
        pos_sample=xyz
        valid = .true.
        print '(a,3f9.4,a,f9.3,a,f9.3,a)', ' XYZ=',xyz,'  T=',temp,' K  P=',pressure,' kPa'
        call a%Delete()
        call b%Delete()
        call pd%Delete()
        call cd%Delete()
    end subroutine

    subroutine check_vertex()
        type(vtkPointPicker) :: point
        type(vtkPointData) :: pd
        type(vtkDataArray) :: a
        type(vtkActor) :: found
        integer(id) :: node

        call point%New()
        call point%SetTolerance(0.001_rp)
        if (point%Pick(100._rp,280._rp,0._rp,scene)/=1_ip) error stop 'point hit'
        call point%GetActor(found)
        if (.not.c_associated(found%GetInternalHandle(),actors(1)%GetInternalHandle())) error stop 'vertex actor'
        node=point%GetPointId()
        if (node/=2_id) error stop 'vertex index'
        call surfaces(1)%GetPointData(pd)
        call pd%GetArray('Temperature',a)
        if (.not.(abs(a%GetComponent(node,0_ip)-294._rp)<1.e-4_rp)) error stop 'point temperature'
        call a%Delete()
        call pd%Delete()
        call found%Delete()
        call point%Delete()
    end subroutine

    subroutine clicked(x,y,ctx) bind(c)
        integer(c_int), value :: x,y
        type(c_ptr), value :: ctx
        integer(ip) :: hit
        integer :: k
        integer(id) :: cell

        calls = calls+1
        hit = picker%Pick(real(x,rp),real(y,rp),0._rp,scene)
        cell = picker%GetCellId()
        call picker%GetActor(selected)
        chosen = -1
        if (hit==0_ip .and. cell==-1_id .and. .not.c_associated(selected%GetInternalHandle())) chosen=0
        if (hit==1_ip .and. cell==0_id) then
            do k=1,2
                if (c_associated(selected%GetInternalHandle(),actors(k)%GetInternalHandle())) chosen=k
            end do
        end if
        print *, 'actor=',chosen,' cell=',cell,' pixel=',x,y
        valid = .false.
        if (fields .and. chosen>0) call sample(chosen,cell)
        if (overlay) then
            call update_panel()
            do k=1,2
                call paint(k,k==chosen)
            end do
            call win%Render()
            if (.not.interactive) call verify_panel()
        end if
    end subroutine

    subroutine run_clicks(show,with_fields,with_overlay)
        logical, intent(in) :: show,with_fields,with_overlay
        type(ForVtkMouseInteractor) :: events
        type(vtkCamera) :: camera
        integer(id) :: tag
        integer :: j
        integer(ip), parameter :: px(4)=[100_ip,300_ip,200_ip,100_ip]
        integer, parameter :: wanted(4)=[1,2,0,1]

        interactive=show
        fields=with_fields
        overlay=with_overlay
        valid=.false.
        call scene%New()
        call make_triangle(1,-1._rp)
        call make_triangle(2,1._rp)
        if (overlay) then
            call scene%SetBackground([0.035_rp,0.06_rp,0.11_rp])
            call make_label(heading,350_ip,21_ip,[0.47_rp,0.86_rp,1._rp])
            call make_label(details,22_ip,16_ip,[1._rp,1._rp,1._rp])
            call update_panel()
        end if
        call win%New()
        call win%SetOffScreenRendering(.not.show)
        call win%SetSize(400_ip,400_ip)
        call win%AddRenderer(scene)
        call scene%GetActiveCamera(camera)
        call camera%SetPosition([0._rp,0._rp,10._rp])
        call camera%SetFocalPoint([0._rp,0._rp,0._rp])
        call camera%ParallelProjectionOn()
        call camera%SetParallelScale(2._rp)
        call scene%ResetCameraClippingRange()
        call picker%New()
        call picker%SetTolerance(0.001_rp)
        call events%New()
        call events%SetRenderWindow(win)
        if (show) call events%Initialize()
        call win%Render()
        tag=events%ForVtkAddLeftButtonPressObserver(clicked)
        if (tag<=0_id) error stop 'observer registration'
        if (show) then
            print *, 'Left click a triangle or background. Press q to quit.'
            call events%Start()
        else
            if (fields) call check_vertex()
            do j=1,4
                call events%ForVtkInvokeLeftButtonPressEvent(px(j),200_ip)
                if (fields) then
                    if (valid .neqv. (wanted(j)>0)) error stop 'field validity'
                    if (valid) then
                        if (.not.(abs(temp-(300._rp+(px(j)-200)*0.1_rp))<1.e-4_rp)) error stop 'temperature'
                        if (pressure/=100._rp+10*wanted(j)) error stop 'pressure'
                    end if
                end if
                if (calls/=j .or. chosen/=wanted(j)) error stop 'actor or event mismatch'
            end do
        end if
        if (fields .and. .not.show) then
            call events%ForVtkInvokeLeftButtonPressEvent(120_ip,180_ip)
            if (.not.valid .or. chosen/=1) error stop 'offset click'
            if (.not.(abs(temp-291._rp)<1.e-4_rp) .or. pressure/=110._rp) error stop 'offset sample'
        end if
        call events%RemoveObserver(tag)
        if (.not.show) then
            call events%ForVtkInvokeLeftButtonPressEvent(300_ip,200_ip)
            if (calls/=merge(5,4,fields)) error stop 'observer removal'
        end if
        call picker%Delete()
        call events%Delete()
        call camera%Delete()
        if (overlay) then
            call heading%Delete()
            call details%Delete()
        end if
        call win%Delete()
        call scene%Delete()
        call actors(1)%Delete()
        call actors(2)%Delete()
        call surfaces(1)%Delete()
        call surfaces(2)%Delete()
        if (.not.show .and. .not.overlay) call paint_retained()
        call selected%Delete()
        if (show) return
        if (overlay) print *, 'PICK04_PASS updates=4 cleared=1' 
        if (fields) then
            print *, 'PICK03_PASS vertex=1 interpolated=4 miss=1'
        else
            print *, 'PICK02_PASS actors=2 clicks=4 miss=1 removed=1 retained=1'
        end if
    end subroutine

    subroutine paint_retained()
        type(vtkProperty) :: prop
        real(rp) :: rgb(3)
        call selected%GetProperty(prop)
        call prop%GetColor(rgb)
        if (.not.all(abs(rgb-[0.15_rp,0.55_rp,0.95_rp])<1.e-5_rp)) error stop 'retained color'
        call prop%Delete()
    end subroutine
end module
