program test_cutter_geometry
    use vtk_precision_m, only: rp, ip, id
    use vtkCutter_m, only: vtkCutter, SINGLE_PRECISION, DOUBLE_PRECISION
    use vtkPlane_m, only: vtkPlane
    use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
    use vtkPolyData_m, only: vtkPolyData
    use vtkPoints_m, only: vtkPoints
    use vtkDoubleArray_m, only: vtkDoubleArray
    use vtkPointData_m, only: vtkPointData
    use vtkCellData_m, only: vtkCellData
    use vtkCellType_m, only: VTK_HEXAHEDRON, VTK_TRIANGLE, VTK_QUAD, VTK_POLYGON
    use vtkType_m, only: VTK_FLOAT, VTK_DOUBLE
    implicit none

    type(vtkUnstructuredGrid) :: grid
    type(vtkPlane) :: plane
    real(rp), parameter :: tol = 1.e-6_rp

    call make_grid()
    call plane%New()
    call plane%SetOrigin([0._rp, 0._rp, 0._rp])
    call plane%SetNormal([1._rp, 0._rp, 0._rp])

    call check(.true., SINGLE_PRECISION, VTK_FLOAT)
    call check(.false., DOUBLE_PRECISION, VTK_DOUBLE)
    call check(.true., DOUBLE_PRECISION, VTK_DOUBLE)
    call grid%Delete()
    call plane%Delete()
    print *, 'SLICE04_CUTTER_GEOMETRY_PASS'

contains

    subroutine make_grid()
        type(vtkPoints) :: pts
        type(vtkDoubleArray) :: temperature, material
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        real(rp) :: xyz(3)
        integer :: i, j, k
        integer(id) :: n, base
        logical :: ok

        call grid%New()
        call pts%New()
        call temperature%New()
        call material%New()
        call temperature%SetName('Temperature')
        call material%SetName('Material')
        call temperature%SetNumberOfComponents(1)
        call material%SetNumberOfComponents(1)

        ! Two separate unit hexahedra; native VTK vertex ordering.
        do k = 0, 1
            base = 8_id*k
            do j = 0, 1
                do i = 0, 3
                    xyz = [real(merge(1,0,i==1.or.i==2),rp), &
                           real(merge(1,0,i>=2)+2*k,rp), real(j,rp)]
                    n = pts%InsertNextPoint(xyz)
                    if (n /= base+4_id*j+i) error stop 'point insertion'
                    n = temperature%InsertNextTuple([field(xyz)])
                    if (n /= base+4_id*j+i) error stop 'scalar insertion'
                end do
            end do
            n = material%InsertNextTuple([real(40+k,rp)])
            if (n /= int(k,id)) error stop 'material insertion'
        end do
        call grid%SetPoints(pts)
        do k = 0, 1
            base = 8_id*k
            n = grid%InsertNextCell(VTK_HEXAHEDRON, base+[0_id,1_id,2_id,3_id,4_id,5_id,6_id,7_id])
            if (n /= int(k,id)) error stop 'hexahedron insertion'
        end do
        call grid%GetPointData(pd)
        call grid%GetCellData(cd)
        call pd%SetScalars(temperature, ok)
        if (.not. ok) error stop 'active scalar'
        if (cd%AddArray(material) < 0) error stop 'material array'
    end subroutine make_grid

    pure function field(x) result(v)
        real(rp), intent(in) :: x(3)
        real(rp) :: v
        v = 10._rp + 2._rp*x(1) + 3._rp*x(2) + 4._rp*x(3)
    end function field

    subroutine check(triangles, precision, data_type)
        logical, intent(in) :: triangles
        integer(ip), intent(in) :: precision, data_type
        type(vtkCutter) :: cutter
        type(vtkPolyData) :: output
        type(vtkPoints) :: pts
        type(vtkPointData) :: pd
        type(vtkCellData) :: cd
        type(vtkDoubleArray) :: temperature, material
        integer(id), allocatable :: ids(:)
        integer(id) :: i
        integer(ip) :: status, cell_type
        integer :: j, section, block
        real(rp) :: x(3), q(3,4), a(3), b(3), v, area, areas(2,2)
        logical :: ok

        call cutter%New()
        call cutter%SetInputData(grid)
        call cutter%SetCutFunction(plane)
        call cutter%GenerateValues(2_ip, 0.25_rp, 0.75_rp)
        call cutter%SetGenerateTriangles(triangles)
        call cutter%GenerateCutScalarsOff()
        call cutter%SetOutputPointsPrecision(precision)
        call cutter%Update()
        call cutter%GetOutput(output)
        call cutter%Delete()

        if (output%GetNumberOfCells() /= merge(8_id,4_id,triangles)) error stop 'cell count'
        call output%GetPoints(pts)
        if (pts%GetDataType() /= data_type) error stop 'output precision'
        call output%GetPointData(pd)
        call output%GetCellData(cd)
        call pd%GetArray('Temperature', temperature)
        call cd%GetArray('Material', material)
        if (temperature%GetNumberOfTuples() /= output%GetNumberOfPoints()) error stop 'point tuples'
        if (material%GetNumberOfTuples() /= output%GetNumberOfCells()) error stop 'cell tuples'

        do i = 0_id, output%GetNumberOfPoints()-1_id
            call pts%GetPoint(i,x,ok)
            if (.not. ok) error stop 'point read'
            if (min(abs(x(1)-0.25_rp),abs(x(1)-0.75_rp)) > tol) error stop 'section position'
            call temperature%GetValue(i,v,ok)
            if (.not. ok) error stop 'scalar read'
            if (abs(v-field(x)) > tol) error stop 'scalar interpolation'
        end do

        areas = 0._rp
        do i = 0_id, output%GetNumberOfCells()-1_id
            call output%GetCellPointIds(i,ids,status)
            if (status /= 0_ip) error stop 'connectivity'
            cell_type = output%GetCellType(i)
            if (triangles) then
                if (cell_type /= VTK_TRIANGLE .or. size(ids) /= 3) error stop 'triangle topology'
            else
                if (cell_type /= VTK_QUAD .and. cell_type /= VTK_POLYGON) error stop 'polygon topology'
                if (size(ids) /= 4) error stop 'polygon size'
            end if
            do j = 1, size(ids)
                call pts%GetPoint(ids(j),q(:,j),ok)
                if (.not. ok) error stop 'cell point read'
            end do
            section = merge(1,2,abs(q(1,1)-0.25_rp)<tol)
            block = merge(1,2,q(2,1)<1.5_rp)
            if (any(abs(q(1,1:size(ids))-q(1,1))>tol)) error stop 'nonplanar cell'
            if (any(q(2,1:size(ids))<2*(block-1)-tol) .or. &
                any(q(2,1:size(ids))>2*(block-1)+1+tol)) error stop 'wrong block'
            if (any(q(3,1:size(ids)) < -tol) .or. any(q(3,1:size(ids)) > 1._rp+tol)) &
                error stop 'outside input'
            call material%GetValue(i,v,ok)
            if (.not. ok) error stop 'material read'
            if (abs(v-real(39+block,rp))>tol) error stop 'cell material'
            area = 0._rp
            do j = 2, size(ids)-1
                a = q(:,j)-q(:,1)
                b = q(:,j+1)-q(:,1)
                area = area + abs(a(2)*b(3)-a(3)*b(2))/2._rp
            end do
            if (area <= tol) error stop 'degenerate cell'
            areas(section,block) = areas(section,block)+area
        end do
        if (any(abs(areas-1._rp)>tol)) error stop 'section area'
        print *, 'TRIANGLES=', triangles, ' PRECISION=', precision, ' AREA=', sum(areas)
    end subroutine check
end program test_cutter_geometry
