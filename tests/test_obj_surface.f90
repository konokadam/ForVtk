program test_obj_surface
    use vtk_precision_m, only: id, ip, rp
    use vtkOBJReader_m, only: vtkOBJReader
    use vtkPolyData_m, only: vtkPolyData
    use vtkPoints_m, only: vtkPoints
    use vtkXMLPolyDataReader_m, only: vtkXMLPolyDataReader
    use vtkPointData_m, only: vtkPointData
    use vtkDataArray_m, only: vtkDataArray
    implicit none

    type(vtkOBJReader) :: reader
    type(vtkXMLPolyDataReader) :: vtp
    character(8) :: mode
    type(vtkPolyData) :: mesh
    type(vtkPoints) :: points
    real(rp), parameter :: expected(3,5) = reshape(real( &
        [0,0,0, 2,0,0, 2,1,0, 0,1,0, 1,2,1], rp), [3,5])
    real(rp) :: xyz(3)
    character(4096) :: path
    integer(id) :: i
    logical :: ok

    call get_command_argument(1, path)
    call get_command_argument(2, mode)
    select case (trim(mode))
    case ('vtp','seam')
        call vtp%New()
        call vtp%SetFileName(trim(path))
        call vtp%Update(ok)
        if (.not. ok) error stop 'VTP read failed'
        call vtp%GetOutput(mesh)
        call vtp%Delete()
    case ('')
        call reader%New()
        call reader%SetFileName(trim(path))
        call reader%Update(ok)
        if (.not. ok) error stop 'OBJ read failed'
        call reader%GetOutput(mesh)
        call reader%Delete()
    case default
        error stop 'Unknown input format'
    end select

    if (mode == 'seam') then
        call verify_seam()
        call mesh%Delete()
        print '(a)', 'OBJ05_PASS faces=2 corners=7 split_positions=2'
        stop
    end if

    if (mesh%GetNumberOfPoints() /= 5_id) error stop 'Unexpected point count'
    if (mesh%GetNumberOfCells() /= 2_id) error stop 'Unexpected cell count'
    call mesh%GetPoints(points)
    do i = 0_id, 4_id
        call points%GetPoint(i, xyz, ok)
        if (.not. ok) error stop 'Missing point'
        if (any(xyz /= expected(:,i+1))) error stop 'Incorrect position'
    end do
    call check_face(0_id, [0_id,1_id,2_id,3_id])
    call check_face(1_id, [3_id,2_id,4_id])
    call points%Delete()
    if (command_argument_count() == 4) then
        call check_attribute(3, reshape([real(rp) :: 0.,0.,1., 0.,0.,1., 0.,-.6,.8, 0.,-.6,.8, 0.,-.8,.6], [3,5]))
        call check_attribute(4, reshape([real(rp) :: 0.,0., 1.,0., 1.,.5, 0.,.5, .5,1.], [2,5]))
    end if
    call mesh%Delete()
    print '(a)', 'OBJ01_PASS points=5 quads=1 triangles=1'

contains
    subroutine verify_seam()
        integer, parameter :: position(7) = [1,2,3,4,4,3,5]
        real(rp), parameter :: uv(2,7) = reshape([real(rp) :: 0,0, 1,0, 1,.5, 0,.5, .25,0, .75,0, .5,1], [2,7])
        real(rp), parameter :: normal(3,2) = reshape([real(rp) :: 0,0,1, 0,-.70710678,.70710678], [3,2])
        type(vtkPointData) :: attributes
        type(vtkDataArray) :: normals, coords
        integer(id), allocatable :: ids(:)
        integer(id) :: face, point, n
        integer(ip) :: status, component
        integer :: corner, j
        character(256) :: name
        real(rp) :: value

        if (mesh%GetNumberOfCells() /= 2_id) error stop 'Seam face count'
        n = mesh%GetNumberOfPoints()
        call mesh%GetPoints(points)
        call mesh%GetPointData(attributes)
        call get_command_argument(3, name)
        call attributes%GetArray(trim(name), normals)
        call get_command_argument(4, name)
        call attributes%GetArray(trim(name), coords)
        if (normals%GetNumberOfComponents() /= 3 .or. coords%GetNumberOfComponents() /= 2) error stop 'Seam components'
        if (normals%GetNumberOfTuples() /= n .or. coords%GetNumberOfTuples() /= n) error stop 'Seam tuple count'

        corner = 0
        do face = 0_id, 1_id
            call mesh%GetCellPointIds(face, ids, status)
            if (status /= 0 .or. size(ids) /= 4-face) error stop 'Seam connectivity'
            do j = 1, size(ids)
                corner = corner + 1
                point = ids(j)
                call points%GetPoint(point, xyz, ok)
                if (.not. ok .or. any(xyz /= expected(:,position(corner)))) error stop 'Seam position'
                do component = 1, 3
                    value = normals%GetComponent(point,component-1)
                    if (.not. (abs(value-normal(component,face+1)) <= 1.e-6_rp)) error stop 'Seam normal'
                end do
                do component = 1, 2
                    value = coords%GetComponent(point,component-1)
                    if (value /= uv(component,corner)) error stop 'Seam UV'
                end do
            end do
        end do
        call points%Delete()
        call attributes%Delete()
        call coords%Delete()
        call normals%Delete()
    end subroutine

    subroutine check_attribute(argument, reference)
        integer, intent(in) :: argument
        real(rp), intent(in) :: reference(:,:)
        type(vtkPointData) :: attributes
        type(vtkDataArray) :: values
        character(256) :: name
        integer(id) :: point
        integer(ip) :: component
        real(rp) :: delta

        call get_command_argument(argument, name)
        call mesh%GetPointData(attributes)
        call attributes%GetArray(trim(name), values)
        if (values%GetNumberOfTuples() /= size(reference,2)) error stop 'Incorrect attribute tuple count'
        if (values%GetNumberOfComponents() /= size(reference,1)) error stop 'Incorrect component count'
        do point = 0_id, size(reference,2)-1
            do component = 0_ip, size(reference,1)-1
                delta = values%GetComponent(point, component) - reference(component+1,point+1)
                if (.not. (abs(delta) <= 1.e-6_rp)) error stop 'Incorrect OBJ point attribute'
            end do
        end do
        call values%Delete()
        call attributes%Delete()
    end subroutine

    subroutine check_face(cell, expected_ids)
        integer(id), intent(in) :: cell, expected_ids(:)
        integer(id), allocatable :: ids(:)
        integer(ip) :: status

        call mesh%GetCellPointIds(cell, ids, status)
        if (status /= 0_ip) error stop 'Cannot access face'
        if (size(ids) /= size(expected_ids)) error stop 'Unexpected face size'
        if (any(ids /= expected_ids)) error stop 'Incorrect face connectivity'
    end subroutine
end program
