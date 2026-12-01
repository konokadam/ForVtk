// ForVtk release validation helper, not a public binding API.
#include <vtkSmartPointer.h>
#include <vtkXMLGenericDataObjectReader.h>
#include <vtkXMLMultiBlockDataReader.h>
#include <vtkDataObject.h>
#include <vtkDataSet.h>
#include <vtkMultiBlockDataSet.h>
#include <vtkPointData.h>
#include <vtkCellData.h>
#include <vtkFieldData.h>
#include <vtkAbstractArray.h>
#include <vtkDataArray.h>
#include <vtkCell.h>
#include <vtkIdList.h>
#include <vtkRectilinearGrid.h>
#include <vtkStructuredGrid.h>
#include <vtkInformation.h>
#include <vtkCompositeDataSet.h>
#include <cmath>
#include <iostream>
#include <string>
#include <algorithm>

static long long checked=0;
static bool eq(double a,double b,double tol) { return a==b || (std::isfinite(a)&&std::isfinite(b)&&std::abs(a-b)<=tol); }
static bool fail(const std::string& p,const std::string& msg) { std::cerr<<"DEEP_FAIL "<<p<<" "<<msg<<'\n';return false; }
static bool arrays(vtkFieldData* a,vtkFieldData* b,const std::string& p,double tol) {
 if(!a||!b)return a==b || fail(p,"null field data");
 if(a->GetNumberOfArrays()!=b->GetNumberOfArrays())return fail(p,"array count");
 for(int i=0;i<a->GetNumberOfArrays();++i){
  auto*x=a->GetAbstractArray(i);auto*y=b->GetAbstractArray(i);
  if(!x||!y)return fail(p,"null array");
  std::string nx=x->GetName()?x->GetName():"",ny=y->GetName()?y->GetName():"";
  if(nx!=ny||x->GetDataType()!=y->GetDataType()||x->GetNumberOfComponents()!=y->GetNumberOfComponents()||x->GetNumberOfTuples()!=y->GetNumberOfTuples())return fail(p,"array metadata "+nx);
  auto*dx=vtkDataArray::SafeDownCast(x);auto*dy=vtkDataArray::SafeDownCast(y);
  if(!dx||!dy)return fail(p,"unsupported nonnumeric array "+nx);
  bool integer=dx->GetDataType()!=VTK_FLOAT&&dx->GetDataType()!=VTK_DOUBLE;
  for(vtkIdType t=0;t<dx->GetNumberOfTuples();++t)for(int c=0;c<dx->GetNumberOfComponents();++c){
   if(!eq(dx->GetComponent(t,c),dy->GetComponent(t,c),integer?0.:tol))return fail(p,"array value "+nx+" tuple="+std::to_string(t)+" component="+std::to_string(c));++checked;
  }
  std::cout<<"DEEP_ARRAY_OK "<<p<<" "<<nx<<" tuples="<<dx->GetNumberOfTuples()<<" components="<<dx->GetNumberOfComponents()<<'\n';
 }
 return true;
}
static bool compare(vtkDataObject*a,vtkDataObject*b,const std::string&p,double tol){
 if(!a||!b)return a==b || fail(p,"null object");
 if(a->GetDataObjectType()!=b->GetDataObjectType())return fail(p,"object type");
 if(auto*ma=vtkMultiBlockDataSet::SafeDownCast(a)){
  auto*mb=vtkMultiBlockDataSet::SafeDownCast(b);
  if(ma->GetNumberOfBlocks()!=mb->GetNumberOfBlocks())return fail(p,"block count");
  for(unsigned i=0;i<ma->GetNumberOfBlocks();++i){
   auto*ia=ma->GetMetaData(i);auto*ib=mb->GetMetaData(i);
   bool na=ia&&ia->Has(vtkCompositeDataSet::NAME()),nb=ib&&ib->Has(vtkCompositeDataSet::NAME());
   if(na!=nb||(na&&std::string(ia->Get(vtkCompositeDataSet::NAME()))!=ib->Get(vtkCompositeDataSet::NAME())))return fail(p,"block name");
   if(!compare(ma->GetBlock(i),mb->GetBlock(i),p+"/block"+std::to_string(i),tol))return false;
  }
  return arrays(a->GetFieldData(),b->GetFieldData(),p+"/FieldData",tol);
 }
 auto*da=vtkDataSet::SafeDownCast(a);auto*db=vtkDataSet::SafeDownCast(b);
 if(!da||!db)return fail(p,"unsupported dataset type");
 if(da->GetNumberOfPoints()!=db->GetNumberOfPoints()||da->GetNumberOfCells()!=db->GetNumberOfCells())return fail(p,"point/cell count");
 for(vtkIdType i=0;i<da->GetNumberOfPoints();++i){double x[3],y[3];da->GetPoint(i,x);db->GetPoint(i,y);for(int c=0;c<3;++c){if(!eq(x[c],y[c],tol))return fail(p,"point "+std::to_string(i));++checked;}}
 for(vtkIdType i=0;i<da->GetNumberOfCells();++i){
  if(da->GetCellType(i)!=db->GetCellType(i))return fail(p,"cell type");
  auto*x=da->GetCell(i)->GetPointIds();auto*y=db->GetCell(i)->GetPointIds();
  if(x->GetNumberOfIds()!=y->GetNumberOfIds())return fail(p,"cell size");
  for(vtkIdType j=0;j<x->GetNumberOfIds();++j){if(x->GetId(j)!=y->GetId(j))return fail(p,"cell connectivity");++checked;}
 }
 if(auto*ra=vtkRectilinearGrid::SafeDownCast(da)){
  auto*rb=vtkRectilinearGrid::SafeDownCast(db);
  for(int axis=0;axis<3;++axis){auto*x=axis==0?ra->GetXCoordinates():axis==1?ra->GetYCoordinates():ra->GetZCoordinates();auto*y=axis==0?rb->GetXCoordinates():axis==1?rb->GetYCoordinates():rb->GetZCoordinates();if(x->GetDataType()!=y->GetDataType()||x->GetNumberOfTuples()!=y->GetNumberOfTuples())return fail(p,"axis metadata");for(vtkIdType i=0;i<x->GetNumberOfTuples();++i){if(!eq(x->GetTuple1(i),y->GetTuple1(i),tol))return fail(p,"axis value");++checked;}}
 }
 return arrays(da->GetPointData(),db->GetPointData(),p+"/PointData",tol)&&arrays(da->GetCellData(),db->GetCellData(),p+"/CellData",tol)&&arrays(da->GetFieldData(),db->GetFieldData(),p+"/FieldData",tol);
}
static vtkSmartPointer<vtkDataObject> read(const std::string& path){
 if(path.size()>=4&&path.substr(path.size()-4)==".vtm"){
  auto r=vtkSmartPointer<vtkXMLMultiBlockDataReader>::New();r->SetFileName(path.c_str());r->Update();auto d=vtkSmartPointer<vtkDataObject>::New();d.TakeReference(r->GetOutputDataObject(0)->NewInstance());d->ShallowCopy(r->GetOutputDataObject(0));return d;
 }
 auto r=vtkSmartPointer<vtkXMLGenericDataObjectReader>::New();r->SetFileName(path.c_str());r->Update();auto*out=r->GetOutputDataObject(0);if(!out)return nullptr;vtkSmartPointer<vtkDataObject>d;d.TakeReference(out->NewInstance());d->ShallowCopy(out);return d;
}
int main(int argc,char**argv){
 if(argc!=4){std::cerr<<"usage: deep_compare input output tolerance\n";return 2;}
 try {double tol=std::stod(argv[3]);if(tol<0||!std::isfinite(tol))return 2;auto a=read(argv[1]);auto b=read(argv[2]);if(!a||!b)return 3;if(!compare(a,b,"root",tol))return 4;std::cout<<"STAGE17_DEEP_EQUAL_PASS checked="<<checked<<'\n';return 0;}catch(const std::exception&e){std::cerr<<"DEEP_EXCEPTION "<<e.what()<<'\n';return 5;}
}
