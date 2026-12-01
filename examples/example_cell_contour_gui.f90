program example_cell_contour_gui
 use vtk_precision_m, only: rp, id
 use vtkDataArray_m, only: vtkDataArray
 use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
 use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
 use vtkDataSetMapper_m, only: vtkDataSetMapper
 use vtkCellDataToPointData_m, only: vtkCellDataToPointData
 use vtkContourFilter_m, only: vtkContourFilter
 use vtkPolyData_m, only: vtkPolyData
 use vtkPointData_m, only: vtkPointData
 use vtkCellData_m, only: vtkCellData
 use vtkLookupTable_m, only: vtkLookupTable
 use vtkScalarBarActor_m, only: vtkScalarBarActor
 use vtkActor_m, only: vtkActor
 use vtkProperty_m, only: vtkProperty
 use vtkRenderer_m, only: vtkRenderer
 use vtkRenderWindow_m, only: vtkRenderWindow
 use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
 implicit none
 type(vtkXMLUnstructuredGridReader) :: reader
 type(vtkUnstructuredGrid) :: grid
 type(vtkCellDataToPointData) :: converter
 type(vtkUnstructuredGrid) :: converted
 type(vtkPointData) :: converted_pd, contour_pd
 type(vtkContourFilter) :: contour
 type(vtkPolyData) :: contour_output
 type(vtkDataSetMapper) :: contour_mapper
 type(vtkActor) :: contour_actor
 type(vtkDataSetMapper) :: mapper
 type(vtkDataArray) :: array
 type(vtkPointData) :: pd
 type(vtkCellData) :: cd
 type(vtkLookupTable) :: lut
 type(vtkScalarBarActor) :: bar
 type(vtkActor) :: actor
 type(vtkProperty) :: prop
 type(vtkRenderer) :: renderer
 type(vtkRenderWindow) :: window
 type(vtkRenderWindowInteractor) :: interactor
 character(1024) :: filename
 integer :: ios,display_mode,association,index,narrays,ncomp,component,status,i,j
 real(rp) :: level
 integer(id) :: ntuples
 real(rp) :: bounds(2),lo,hi,u
 character(:),allocatable :: name
 logical :: ok
 print *, 'RC3-D17C CellData contour with original mesh overlay'
 print *, 'VTU file path (Enter for included tetra sample):'
 read(*,'(A)',iostat=ios) filename
 if(ios/=0) error stop 'Could not read path'
 if(len_trim(filename)==0) filename='examples/tutorials/data/unstructured_grid.vtu'
 print *, 'Mesh display: 1=surface, 2=wireframe, 3=surface with edges'
 read(*,*,iostat=ios) display_mode
 if(ios/=0) error stop 'Invalid mesh display input'
 if(display_mode<1.or.display_mode>3) error stop 'Invalid display mode'
 call reader%New()
 call reader%SetFileName(trim(filename))
 call reader%Update(ok)
 if(.not.ok) error stop 'VTU reader Update failed'
 call reader%GetOutput(grid)
 print *, 'VTU FILE=',trim(filename)
 print *, 'VTU POINTS=',grid%GetNumberOfPoints(), ' CELLS=',grid%GetNumberOfCells()
 if(grid%GetNumberOfPoints()<1_id.or.grid%GetNumberOfCells()<1_id) &
   error stop 'Empty or invalid VTU mesh'
 call grid%GetPointData(pd)
 call grid%GetCellData(cd)
 print *, 'POINT ARRAYS=',pd%GetNumberOfArrays(),' CELL ARRAYS=',cd%GetNumberOfArrays()
 call list_arrays(pd%GetNumberOfArrays(),0)
 call list_arrays(cd%GetNumberOfArrays(),1)
 if(cd%GetNumberOfArrays()<1) error stop 'No CellData arrays'
 narrays=cd%GetNumberOfArrays()
 print *, 'Contour CellData array index (0-based):'
 read(*,*,iostat=ios) index
 if(ios/=0.or.index<0.or.index>=narrays) error stop 'Invalid array index'
 call cd%GetArray(index,array)
 ncomp=array%GetNumberOfComponents()
 ntuples=array%GetNumberOfTuples()
 if(ncomp/=1) error stop 'Requires numeric one-component CellData'
 if(ntuples/=grid%GetNumberOfCells()) error stop 'Cell tuple mismatch'
 name=cd%GetArrayName(index)
 call array%GetRange(bounds,0,ok)
 call array%Delete()
 if(.not.ok) error stop 'Range unavailable'
 lo=bounds(1); hi=bounds(2)
 if(hi<=lo) error stop 'Constant field cannot produce meaningful contour'
 level=0.5_rp*(lo+hi)
 print *, 'Contour level (Enter for midpoint):',level
 block
 character(256) :: line
 read(*,'(A)',iostat=ios) line
 if(ios/=0) error stop 'Invalid contour input'
 if(len_trim(line)>0) then
  read(line,*,iostat=ios) level
  if(ios/=0) error stop 'Invalid contour level'
 endif
 end block
 if(level<=lo.or.level>=hi) error stop 'Contour level must be strictly inside data range'
 call converter%New()
 call converter%SetInputData(grid)
 call converter%PassCellDataOn()
 call converter%Update()
 call converter%GetOutput(converted)
 call converted%GetPointData(converted_pd)
 print *, 'CONVERTED POINT ARRAYS=',converted_pd%GetNumberOfArrays()
 call converted_pd%SetActiveScalars(name,ok)
 if(.not.ok) error stop 'SetActiveScalars failed'
 call contour%New()
 call contour%SetInputData(converted)
 call contour%SetValue(0,level)
 call contour%Update()
 call contour%GetOutput(contour_output)
 print *, 'CONTOUR=',name,' LEVEL=',level
 print *, 'CONTOUR POINTS=',contour_output%GetNumberOfPoints(), &
  ' CELLS=',contour_output%GetNumberOfCells()
 if(contour_output%GetNumberOfPoints()<1_id) error stop 'Empty contour: check topology/level'
 call mapper%New()
 call mapper%SetInputData(grid)

 call contour_mapper%New()
 call contour_mapper%SetInputData(contour_output)
 ! A single isosurface has a constant scalar value: use the source range.
 call contour_output%GetPointData(contour_pd)
 call contour_pd%SetActiveScalars(name,ok)
 if(.not.ok) error stop 'Contour scalar array missing'
 call lut%New()
 call lut%SetRange(lo,hi)
 call lut%SetHueRange(0.667_rp,0.0_rp)
 call lut%Build()
 ! Color the original mesh by the selected cell field, using the same LUT.
 call mapper%SetScalarModeToUseCellFieldData()
 call mapper%SelectColorArray(name)
 call mapper%SetLookupTable(lut)
 call mapper%SetScalarRange(lo,hi)
 call mapper%SetColorModeToMapScalars()
 call mapper%ScalarVisibilityOn()
 call contour_mapper%SetScalarModeToUsePointFieldData()
 call contour_mapper%SelectColorArray(name)
 call contour_mapper%SetLookupTable(lut)
 call contour_mapper%SetScalarRange(lo,hi)
 call contour_mapper%SetColorModeToMapScalars()
 call contour_mapper%ScalarVisibilityOn()
 call contour_actor%New()
 call contour_actor%SetMapper(contour_mapper)
 call actor%New()
 call actor%SetMapper(mapper)
 call actor%GetProperty(prop)
 call prop%SetOpacity(0.65_rp)
 select case(display_mode)
 case(1)
  call prop%SetRepresentationToSurface()
  call prop%SetEdgeVisibility(.false.)
 case(2)
  call prop%SetRepresentationToWireframe()
  call prop%SetEdgeVisibility(.false.)
 case(3)
  call prop%SetRepresentationToSurface()
  call prop%SetEdgeVisibility(.true.)
  call prop%SetEdgeColor([0.10_rp,0.10_rp,0.10_rp])
 end select
 call renderer%New()
 call renderer%AddActor(actor)
 call renderer%AddActor(contour_actor)
 call bar%New()
 call bar%SetLookupTable(lut)
 call bar%SetTitle(name)
 call bar%SetNumberOfLabels(5)
 call renderer%AddActor2D(bar)

 call renderer%SetBackground(0.12_rp,0.16_rp,0.22_rp)
 call renderer%ResetCamera()
 call window%New()
 call window%SetSize(1000,750)
 call window%SetWindowName('ForVtk VTU Cell Contour')
 call window%SetOffScreenRendering(.false.)
 call window%AddRenderer(renderer)
 call interactor%New()
 call interactor%SetRenderWindow(window)
 call interactor%Initialize()
 call window%Render()
 print *, 'RC3-D17C GUI READY; close window to finish'
 call interactor%Start()
 print *, 'VTU CELL CONTOUR GUI RETURNED'
 call interactor%Delete()
 call window%Delete()
 call renderer%Delete()
 call prop%Delete()
 call actor%Delete()
 call mapper%Delete()
 call contour_actor%Delete()
 call contour_mapper%Delete()
 call bar%Delete()
 call lut%Delete()
 call contour_pd%Delete()
 call contour_output%Delete()
 call contour%Delete()
 call converted_pd%Delete()
 call converted%Delete()
 call converter%Delete()
 call cd%Delete()
 call pd%Delete()
 call grid%Delete()
 call reader%Delete()
contains
 subroutine list_arrays(n,cell)
  type(vtkDataArray) :: item
  integer,intent(in) :: n,cell
  integer :: k,comps,st
  integer(id) :: tuples
  character(:),allocatable :: aname
  do k=0,n-1
   if(cell==0) then
    aname=pd%GetArrayName(k)
    call pd%GetArray(k,item)
   else
    aname=cd%GetArrayName(k)
    call cd%GetArray(k,item)
   endif
   comps=item%GetNumberOfComponents()
   call item%Delete()
   if(comps>=0) then
    print '(A,I0,A,A,A,I0)', ' [',k,'] ',aname,' components=',comps
   else
    print '(A,I0,A,A)', ' [',k,'] ',aname,' (non-numeric)'
   endif
  enddo
 end subroutine
end program
