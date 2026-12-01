program example_multicomponent_dataarray
use vtkDataArray_m,only:vtkDataArray
use ForVtkVectorFixture_m,only:ForVtkMakeTestVelocityArray
implicit none
type(vtkDataArray)::v
real(kind(1.0d0))::xyz(3), expected(3)
integer::i,j
call ForVtkMakeTestVelocityArray(v)
if(v%GetNumberOfComponents()/=3)error stop 'FAIL components'
if(v%GetNumberOfTuples()/=2)error stop 'FAIL tuples'
print *, 'PASS vtkDataArray vector metadata components=3 tuples=2'
do i=0,1
 call v%GetTuple3(i,xyz)
 if(i==0)then
  expected=[1.0d0,2.0d0,3.0d0]
 else
  expected=[-4.0d0,5.5d0,6.0d0]
 endif
 if(any(abs(xyz-expected)>1.0d-12))error stop 'FAIL GetTuple3'
 do j=0,2
  if(abs(v%GetComponent(i,j)-expected(j+1))>1.0d-12)error stop 'FAIL GetComponent'
 enddo
enddo
print *, 'PASS vtkDataArray GetTuple3 vectors (2 tuples)'
print *, 'PASS vtkDataArray default-integer GetComponent (6 values)'
call v%Delete()
print *, 'Multicomponent array checks completed successfully.'
end program
