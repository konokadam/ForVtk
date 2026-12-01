program example_cell_to_point
 use vtk_precision_m, only: rp
 use vtkXMLUnstructuredGridReader_m,only:vtkXMLUnstructuredGridReader
 use vtkUnstructuredGrid_m,only:vtkUnstructuredGrid
 use vtkPointData_m,only:vtkPointData
 use vtkCellData_m,only:vtkCellData
 use vtkCellDataToPointData_m,only:vtkCellDataToPointData
 use vtkContourFilter_m,only:vtkContourFilter
 use vtkPolyData_m,only:vtkPolyData
 implicit none
 type(vtkXMLUnstructuredGridReader)::reader
 type(vtkUnstructuredGrid)::grid,converted
 type(vtkPointData)::pd
 type(vtkCellData)::cd
 type(vtkCellDataToPointData)::converter
 type(vtkContourFilter)::contour
 type(vtkPolyData)::surface
 character(2048)::path
 character(:),allocatable::name
 integer::i,idx,ios
 logical::ok
 real(rp)::level
 print *, 'RC3-D17B: VTU file path:'
 read(*,'(A)',iostat=ios) path
 if(ios/=0.or.len_trim(path)==0) error stop 'VTU path required'
 call reader%New()
 call reader%SetFileName(trim(path))
 call reader%Update(ok)
 if(.not.ok) error stop 'Reader update failed'
 call reader%GetOutput(grid)
 call grid%GetCellData(cd)
 print *, 'CELL ARRAYS=',cd%GetNumberOfArrays()
 do i=0,cd%GetNumberOfArrays()-1
  print '(I0,2A)',i,' ',cd%GetArrayName(i)
 enddo
 print *, 'Select scalar CellData index (0-based; RTData=3 for flow_0_0.vtu):'
 read(*,*,iostat=ios) idx
 if(ios/=0.or.idx<0.or.idx>=cd%GetNumberOfArrays()) error stop 'Invalid index'
 name=cd%GetArrayName(idx)
 print *, 'Contour level (e.g. 160 for RTData):'
 read(*,*,iostat=ios) level
 if(ios/=0) error stop 'Invalid contour level'
 call converter%New()
 call converter%SetInputData(grid)
 call converter%PassCellDataOn()
 call converter%Update()
 call converter%GetOutput(converted)
 call converted%GetPointData(pd)
 print *, 'CONVERTED POINT ARRAYS=',pd%GetNumberOfArrays()
 call pd%SetActiveScalars(name,ok)
 if(.not.ok) error stop 'Converted point scalar not available (choose 1-component array)'
 call contour%New()
 call contour%SetInputData(converted)
 call contour%SetValue(0,level)
 call contour%Update()
 call contour%GetOutput(surface)
 print *, 'CONTOUR=',name,' LEVEL=',level
 print *, 'CONTOUR POINTS=',surface%GetNumberOfPoints(),' CELLS=',surface%GetNumberOfCells()
 if(surface%GetNumberOfCells()<=0) error stop 'Empty contour; choose a level inside field range'
 print *, 'RC3-D17B CELL TO POINT CONTOUR PASS'
 call surface%Delete()
 call contour%Delete()
 call pd%Delete()
 call converted%Delete()
 call converter%Delete()
 call cd%Delete()
 call grid%Delete()
 call reader%Delete()
end program
