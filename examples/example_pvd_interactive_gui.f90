! Stage 14K1: two PVD steps, sequential interactive windows, point scalar coloring.
program stage14k3_pvd_interactive_gui
 use, intrinsic :: iso_fortran_env, only: real64,int64
 use ForVtkPVDCollection_m, only: ForVtkPVDEntry,ForVtkPVDRead,ForVtkPVDWrite
 use vtkXMLUnstructuredGridReader_m, only: vtkXMLUnstructuredGridReader
 use vtkUnstructuredGrid_m, only: vtkUnstructuredGrid
 use vtkDataSetMapper_m, only: vtkDataSetMapper
 use vtkActor_m, only: vtkActor
 use vtkRenderer_m, only: vtkRenderer
 use vtkRenderWindow_m, only: vtkRenderWindow
 use vtkRenderWindowInteractor_m, only: vtkRenderWindowInteractor
 use vtkLookupTable_m, only: vtkLookupTable
 use vtkScalarBarActor_m, only: vtkScalarBarActor
 implicit none
 type(ForVtkPVDEntry) :: entries(2)
 type(ForVtkPVDEntry),allocatable :: loaded(:)
 type(vtkXMLUnstructuredGridReader) :: reader
 type(vtkUnstructuredGrid) :: grid
 type(vtkDataSetMapper) :: mapper
 type(vtkActor) :: actor
 type(vtkRenderer) :: renderer
 type(vtkRenderWindow) :: window
 type(vtkRenderWindowInteractor) :: interactor
 type(vtkLookupTable) :: lut
 type(vtkScalarBarActor) :: bar
 character(1024) :: path(2)
 integer :: i,ierr
 logical :: exists,ok
 if(command_argument_count()/=2) error stop 'USAGE: stage14k1_pvd_color_gui <step0.vtu> <step1.vtu>'
 do i=1,2
   call get_command_argument(i,path(i))
   inquire(file=trim(path(i)),exist=exists)
   if(.not.exists) error stop 'STAGE14K3 INPUT MISSING'
   entries(i)%timestep=real(i-1,real64)
   entries(i)%part=0
   entries(i)%file=trim(path(i))
 enddo
 if(trim(path(1))==trim(path(2))) error stop 'STAGE14K3 DISTINCT INPUTS REQUIRED'
 call ForVtkPVDWrite('stage14k1_gui.pvd',entries,ierr)
 if(ierr/=0) error stop 'STAGE14K3 PVD WRITE'
 call ForVtkPVDRead('stage14k1_gui.pvd',loaded,ierr)
 if(ierr/=0.or.size(loaded)/=2) error stop 'STAGE14K3 PVD READ'
 call reader%New()
 call reader%SetFileName(trim(loaded(1)%file))
 call reader%Update(ok)
 if(.not.ok) error stop 'STAGE14K3 VTU READ'
 call reader%GetOutput(grid)
 if(grid%GetNumberOfPoints()<=0_int64) error stop 'STAGE14K3 EMPTY DATA'
 call mapper%New()
 call mapper%SetInputData(grid)
 call mapper%ScalarVisibilityOn()
 call mapper%SetScalarModeToUsePointFieldData()
 call mapper%SelectColorArray('Temperature')
 call mapper%SetScalarRange(100.0d0,300.0d0)
 call lut%New()
 call lut%SetRange(100.0d0,300.0d0)
 call lut%Build()
 call mapper%SetLookupTable(lut)
 call bar%New()
 call bar%SetLookupTable(lut)
 call bar%SetTitle('Temperature')
 call bar%SetNumberOfLabels(5)
 call actor%New()
 call actor%SetMapper(mapper)
 call renderer%New()
 call renderer%AddActor(actor)
 call renderer%AddActor2D(bar)
 call renderer%SetBackground(0.12d0,0.16d0,0.22d0)
 call renderer%ResetCamera()
 call window%New()
 call window%SetSize(1000,750)
 call window%SetWindowName('ForVtk PVD Temperature - Left/Right switch time')
 call window%SetOffScreenRendering(.false.)
 call window%AddRenderer(renderer)
 call interactor%New()
 call interactor%SetRenderWindow(window)
 ok=interactor%ForVtkEnablePVDHotkeys(mapper,trim(loaded(1)%file),trim(loaded(2)%file))
 if(.not.ok) error stop 'STAGE14K3 HOTKEY INSTALL FAILED'
 print '(a)', 'Use Left / Right arrow keys in ONE VTK window. Close window to finish.'
 call interactor%Initialize()
 call window%Render()
 call interactor%Start()
 call interactor%Delete()
 call window%Delete()
 call renderer%Delete()
 call bar%Delete()
 call actor%Delete()
 call mapper%Delete()
 call lut%Delete()
 call reader%Delete()
 print '(a)', 'STAGE14K3 ONE-WINDOW PVD GUI COMPLETED'
end program
