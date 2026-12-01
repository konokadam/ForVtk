program example_tetra_volume_contour
 use iso_fortran_env, only: real64,int64
 use vtkCellType_m, only: VTK_TETRA
 use vtkPoints_m, only: vtkPoints
 use vtkDoubleArray_m, only: vtkDoubleArray
 use vtkDataArray_m, only: vtkDataArray
 use vtkPointData_m, only: vtkPointData
 use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
 use vtkContourFilter_m, only: vtkContourFilter
 use vtkPolyData_m, only: vtkPolyData
 use vtkDataSetMapper_m, only: vtkDataSetMapper
 use vtkMapper_m, only: VTK_SCALAR_MODE_USE_POINT_FIELD_DATA, VTK_COLOR_MODE_MAP_SCALARS
 use vtkLookupTable_m, only: vtkLookupTable
 use vtkScalarBarActor_m, only: vtkScalarBarActor
 use vtkActor_m, only: vtkActor
 use vtkProperty_m, only: vtkProperty, VTK_WIREFRAME, VTK_SURFACE
 use vtkRenderer_m, only: vtkRenderer
 use vtkRenderWindow_m, only: vtkRenderWindow
 use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
 implicit none
 type(vtkPoints) :: pts,op
 type(vtkDoubleArray) :: temp,pressure
 type(vtkDataArray) :: ot,opr
 type(vtkPointData) :: pd,opd
 type(vtkUnstructuredGrid) :: grid
 type(vtkContourFilter) :: contour
 type(vtkPolyData) :: out
 type(vtkDataSetMapper) :: mapper, mesh_mapper
 type(vtkLookupTable) :: lut
 type(vtkScalarBarActor) :: bar
 type(vtkActor) :: actor, mesh_actor
 type(vtkProperty) :: mesh_property
 type(vtkRenderer) :: renderer
 type(vtkRenderWindow) :: window
 type(vtkRenderWindowInteractor) :: interactor
 character(11) :: color_name
 integer(int64) :: id,i,j,kz,n0,n1,n2,n3,n4,n5,n6,n7
 integer :: mode,step,color_choice,bar_choice,range_choice,ios,k,display_mode
 integer,parameter :: ncolors=256, nx=9, ny=9, nz=9
 logical :: ok
 real(real64) :: xyz(3),tv,pv,rgba(4),lut_range(2),mapper_range(2),lo,hi,t
 real(real64),parameter :: tol=1.e-9_real64, pi=acos(-1._real64)
 print *, '3D tetrahedral volume contour: 1=pressure (20), 2=temperature (200)'
 read(*,*,iostat=ios) mode
 if(ios/=0.or.mode<1.or.mode>2) error stop 'Invalid contour choice'
 print *, 'coloring: 1=temperature, 2=pressure'
 read(*,*,iostat=ios) color_choice
 if(ios/=0.or.color_choice<1.or.color_choice>2) error stop 'Invalid color choice'
 print *, 'scalar bar: 0=off, 1=on'
 read(*,*,iostat=ios) bar_choice
 if(ios/=0.or.bar_choice<0.or.bar_choice>1) error stop 'Invalid scalar bar choice'
 print *, 'color range: 1=default, 2=custom'
 read(*,*,iostat=ios) range_choice
 if(ios/=0.or.range_choice<1.or.range_choice>2) error stop 'Invalid range choice'
 print *, 'mesh display: 1=surface, 2=wireframe, 3=surface with edges'
 read(*,*,iostat=ios) display_mode
 if(ios/=0.or.display_mode<1.or.display_mode>3) error stop 'Invalid mesh display mode'
 step=2*(mode-1)+color_choice
 ! A true 3D volume, NOT a warped surface: 9^3 points, 3072 tetrahedra.
 ! Six tetrahedra per hexahedral cell using the common 0 -> 7 diagonal.
 call pts%New()
 do kz=0,nz-1
  do j=0,ny-1
   do i=0,nx-1
    xyz=[real(i,real64)/real(nx-1,real64), &
         real(j,real64)/real(ny-1,real64), &
         real(kz,real64)/real(nz-1,real64)]
    id=pts%InsertNextPoint(xyz)
   enddo
  enddo
 enddo
 call grid%New()
 call grid%SetPoints(pts)
 do kz=0,nz-2
  do j=0,ny-2
   do i=0,nx-2
    n0=int(kz*nx*ny+j*nx+i,int64)
    n1=n0+1_int64
    n2=n0+int(nx,int64)
    n3=n2+1_int64
    n4=n0+int(nx*ny,int64)
    n5=n4+1_int64
    n6=n4+int(nx,int64)
    n7=n6+1_int64
    id=grid%InsertNextCell(VTK_TETRA,[n0,n1,n3,n7])
    if(id<0) error stop 'Tetra 1 insertion failed'
    id=grid%InsertNextCell(VTK_TETRA,[n0,n3,n2,n7])
    if(id<0) error stop 'Tetra 2 insertion failed'
    id=grid%InsertNextCell(VTK_TETRA,[n0,n2,n6,n7])
    if(id<0) error stop 'Tetra 3 insertion failed'
    id=grid%InsertNextCell(VTK_TETRA,[n0,n6,n4,n7])
    if(id<0) error stop 'Tetra 4 insertion failed'
    id=grid%InsertNextCell(VTK_TETRA,[n0,n4,n5,n7])
    if(id<0) error stop 'Tetra 5 insertion failed'
    id=grid%InsertNextCell(VTK_TETRA,[n0,n5,n1,n7])
    if(id<0) error stop 'Tetra 6 insertion failed'
   enddo
  enddo
 enddo
 if(grid%GetNumberOfPoints()/=int(nx*ny*nz,int64)) error stop '3D point count'
 if(grid%GetNumberOfCells()/=int(6*(nx-1)*(ny-1)*(nz-1),int64)) &
   error stop '3D tetra count'
 call temp%New()
 call temp%SetName('temperature')
 call temp%SetNumberOfComponents(1)
 call pressure%New()
 call pressure%SetName('pressure')
 call pressure%SetNumberOfComponents(1)
 do kz=0,nz-1
  do j=0,ny-1
   do i=0,nx-1
    xyz=[real(i,real64)/real(nx-1,real64), &
         real(j,real64)/real(ny-1,real64), &
         real(kz,real64)/real(nz-1,real64)]
    tv=100._real64+200._real64*xyz(1)+ &
       35._real64*sin(pi*xyz(2))*sin(pi*xyz(1))+ &
       20._real64*xyz(3)
    pv=10._real64+20._real64*xyz(2)+ &
       4._real64*sin(2._real64*pi*xyz(1))*sin(pi*xyz(2))+ &
       3._real64*xyz(3)
    id=temp%InsertNextTuple([tv])
    id=pressure%InsertNextTuple([pv])
   enddo
  enddo
 enddo
 print *, '3D volume nodes=',nx*ny*nz, &
    ' tetrahedra=',6*(nx-1)*(ny-1)*(nz-1)
 call grid%GetPointData(pd)
 id=pd%AddArray(temp)
 if(id<0) error stop 'AddArray temperature failed'
 id=pd%AddArray(pressure)
 if(id<0) error stop 'AddArray pressure failed'
 call pd%SetActiveScalars('missing_field',ok)
 if(ok) error stop 'unknown scalar unexpectedly accepted'
 call lut%New()
 call lut%SetNumberOfTableValues(ncolors)
 call lut%SetRange(0._real64,1._real64)
 call lut%Build()
 call fill_gradient(lut)
 call lut%GetTableValue(0,rgba)
 if(any(abs(rgba-[0._real64,0._real64,1._real64,1._real64])>tol)) &
  error stop 'LUT lower table entry'
 call lut%GetTableValue(ncolors-1,rgba)
 if(any(abs(rgba-[1._real64,0._real64,0._real64,1._real64])>tol)) &
  error stop 'LUT upper table entry'
 call lut%GetTableValue(127,rgba)
 t=127._real64/255._real64
 ! vtkLookupTable stores channels in 8-bit bytes (<=1/255 round-trip error).
 if(abs(rgba(1)-t)>1._real64/255._real64+tol .or. &
    abs(rgba(3)-(1._real64-t))>1._real64/255._real64+tol) &
   error stop 'intermediate gradient color mismatch'
 print *, 'LUT colors=',ncolors,' intermediate RGB=',rgba(1:3)
 call mapper%New()
 call mapper%SetLookupTable(lut)
 call mapper%ScalarVisibilityOn()
 call mapper%SetScalarModeToUsePointFieldData()
 call mapper%SetColorModeToMapScalars()
 if(mapper%ForVtkGetScalarMode()/= VTK_SCALAR_MODE_USE_POINT_FIELD_DATA) error stop 'scalar mode'
 if(mapper%ForVtkGetColorMode()/= VTK_COLOR_MODE_MAP_SCALARS) error stop 'color mode'
 call contour%New()
 call contour%SetInputData(grid)
 do step=step,step
  if(mode==1) then
   call pd%SetActiveScalars('pressure',ok)
   call contour%SetValue(0,20._real64)
  else
   call pd%SetActiveScalars('temperature',ok)
   call contour%SetValue(0,200._real64)
  endif
  if(.not.ok) error stop 'SetActiveScalars failed'
  call pd%GetArray('temperature',ot)
  call pd%GetArray('pressure',opr)
  if(ot%GetNumberOfTuples()/=int(nx*ny*nz,int64).or. &
     opr%GetNumberOfTuples()/=int(nx*ny*nz,int64)) &
   error stop 'input arrays lost'
  call ot%Delete()
  call opr%Delete()
  call contour%Update()
  call contour%GetOutput(out)
  if(out%GetNumberOfPoints()<20_int64.or.out%GetNumberOfCells()<10_int64) &
   error stop 'contour geometry mismatch'
  if(color_choice==1) then
   color_name='temperature'
  else
   color_name='pressure'
  endif
  call mapper%SetInputData(out)
  call mapper%SelectColorArray(trim(color_name))
  if(trim(color_name)=='temperature') then
   lo=100._real64
   hi=300._real64
  else
   lo=10._real64
   hi=30._real64
  endif
  if(range_choice==2) then
   print *, 'Enter scalar range lower and upper limits:'
   read(*,*,iostat=ios) lo,hi
   if(ios/=0.or.hi<=lo) error stop 'Invalid scalar range'
  endif
  call lut%SetRange(lo,hi)
  call lut%Build()
  call fill_gradient(lut)
  call lut%GetRange(lut_range)
  if(any(abs(lut_range-[lo,hi])>tol)) error stop 'LUT range'
  call mapper%SetScalarRange(lo,hi)
  call mapper%ForVtkGetScalarRange(mapper_range)
  if(any(abs(mapper_range-[lo,hi])>tol)) error stop 'mapper range'
  if(mapper%ForVtkGetScalarMode()/= VTK_SCALAR_MODE_USE_POINT_FIELD_DATA .or. &
      mapper%ForVtkGetColorMode()/= VTK_COLOR_MODE_MAP_SCALARS) &
   error stop 'mapper state lost'
  if(mapper%ForVtkGetInputNumberOfPoints()/=out%GetNumberOfPoints()) error stop 'mapper input mismatch'
  if(.not.mapper%ForVtkIsColorArraySelected(trim(color_name))) &
   error stop 'selected coloring array mismatch'
  call out%GetPoints(op)
  call out%GetPointData(opd)
  call opd%GetArray('temperature',ot)
  call opd%GetArray('pressure',opr)
  if(ot%GetNumberOfTuples()/=out%GetNumberOfPoints().or. &
     opr%GetNumberOfTuples()/=out%GetNumberOfPoints()) &
   error stop 'output arrays lost'
  do i=0_int64,out%GetNumberOfPoints()-1_int64
   call op%GetPoint(i,xyz,ok)
   if(.not.ok) error stop 'GetPoint failed'
   tv=ot%GetComponent(i,0)
   pv=opr%GetComponent(i,0)
   ! Both scalar fields must be interpolated and remain in their source ranges.
   if(tv<99._real64.or.tv>356._real64) error stop 'Temperature out of bounds'
   if(pv<5._real64.or.pv>38._real64) error stop 'Pressure out of bounds'
   if(mode==1.and.abs(pv-20._real64)>1.e-7_real64) &
    error stop 'Pressure contour level mismatch'
   if(mode==2.and.abs(tv-200._real64)>1.e-7_real64) &
    error stop 'Temperature contour level mismatch'
  enddo
  print *, 'step=',step,' mode=',mode,' color=',trim(color_name), &
   ' points=',out%GetNumberOfPoints(), &
   ' cells=',out%GetNumberOfCells()
  call ot%Delete()
  call opr%Delete()
  call opd%Delete()
  call op%Delete()
  call out%Delete()
 enddo
 call bar%New()
 call bar%SetLookupTable(lut)
 call bar%SetNumberOfLabels(5)
 if(color_choice==1) then
  call bar%SetTitle('Temperature')
 else
  call bar%SetTitle('Pressure')
 endif
 ! Render original tetrahedral volume independently from contour polydata.
 call mesh_mapper%New()
 call mesh_mapper%SetInputData(grid)
 call mesh_mapper%SetLookupTable(lut)
 call mesh_mapper%ScalarVisibilityOn()
 call mesh_mapper%SetScalarModeToUsePointFieldData()
 call mesh_mapper%SetColorModeToMapScalars()
 call mesh_mapper%SelectColorArray(trim(color_name))
 call mesh_mapper%SetScalarRange(lo,hi)
 if(mesh_mapper%ForVtkGetInputNumberOfPoints()/=int(nx*ny*nz,int64)) &
  error stop 'original mesh mapper mismatch'
 call mesh_actor%New()
 call mesh_actor%SetMapper(mesh_mapper)
 call mesh_actor%GetProperty(mesh_property)
 select case(display_mode)
 case(1)
  call mesh_property%SetRepresentationToSurface()
  call mesh_property%SetEdgeVisibility(.false.)
 case(2)
  call mesh_property%SetRepresentationToWireframe()
  call mesh_property%SetEdgeVisibility(.false.)
 case(3)
  call mesh_property%SetRepresentationToSurface()
  call mesh_property%SetEdgeVisibility(.true.)
  call mesh_property%SetEdgeColor([0.10_real64,0.10_real64,0.10_real64])
 end select
 if(display_mode==2) then
  if(mesh_property%GetRepresentation()/= VTK_WIREFRAME) error stop 'Wireframe state mismatch'
 else
  if(mesh_property%GetRepresentation()/= VTK_SURFACE) error stop 'Surface state mismatch'
 endif
 if(mesh_property%GetEdgeVisibility().neqv.(display_mode==3)) &
  error stop 'Edge visibility state mismatch'
 print *, 'original mesh=',nx*ny*nz,' points,',6*(nx-1)*(ny-1)*(nz-1),' tetrahedra'
 call actor%New()
 call actor%SetMapper(mapper)
 call renderer%New()
 call renderer%AddActor(mesh_actor)
 call renderer%AddActor(actor)
 if(bar_choice==1) call renderer%AddActor2D(bar)
 call renderer%SetBackground(0.12_real64,0.16_real64,0.22_real64)
 call renderer%ResetCamera()
 call window%New()
 call window%SetSize(1000,750)
 call window%SetWindowName('ForVtk Mesh + Contour')
 call window%SetOffScreenRendering(.false.)
 call window%AddRenderer(renderer)
 call interactor%New()
 call interactor%SetRenderWindow(window)
 call interactor%Initialize()
 call window%Render()
 print *, 'color range=',lo,hi
 print *, 'GUI READY; close window to finish'
 call interactor%Start()
 print *, 'Tetrahedral volume and isosurface window closed.'
 call interactor%Delete()
 call window%Delete()
 call renderer%Delete()
 call mesh_property%Delete()
 call mesh_actor%Delete()
 call mesh_mapper%Delete()
 call actor%Delete()
 call bar%Delete()
 call mapper%Delete()
 call lut%Delete()
 call contour%Delete()
 call pd%Delete()
 call pressure%Delete()
 call temp%Delete()
 call grid%Delete()
 call pts%Delete()
contains
 subroutine fill_gradient(table)
  type(vtkLookupTable),intent(inout) :: table
  integer :: j
  real(real64) :: u
  do j=0,ncolors-1
   u=real(j,real64)/real(ncolors-1,real64)
   call table%SetTableValue(j,u,0._real64,1._real64-u,1._real64)
  enddo
 end subroutine fill_gradient
end program
