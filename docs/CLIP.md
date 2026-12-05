# Clip / Kesme

## Implicit functions / Örtük fonksiyonlar

`vtkImplicitFunction` is an abstract base type. `vtkPlane` represents a plane defined by its origin and normal. / `vtkImplicitFunction` soyut temel tiptir. `vtkPlane`, başlangıç noktası ve normal vektörüyle tanımlanan düzlemi temsil eder.

```fortran
use vtkPlane_m, only: vtkPlane
use vtk_precision_m, only: rp
! Declarations / Bildirimler
type(vtkPlane) :: plane
real(rp) :: value, gradient(3)

call plane%New()
call plane%SetOrigin([1.0_rp, 0.0_rp, 0.0_rp])
call plane%SetNormal([1.0_rp, 0.0_rp, 0.0_rp])
value = plane%FunctionValue([2.0_rp, 0.0_rp, 0.0_rp])
call plane%FunctionGradient([2.0_rp, 0.0_rp, 0.0_rp], gradient)
call plane%Delete()
```

`SetOrigin`, `GetOrigin`, `SetNormal`, `GetNormal` use three-element `real(rp)` arrays. `FunctionValue` returns `real(rp)`; `FunctionGradient` writes a three-element array. / Bu metotlar üç bileşenli diziler kullanır; fonksiyon değeri skalerdir. Use a unit normal for signed distance interpretation. / İşaretli uzaklık yorumu için birim normal kullanın.

This interface evaluates implicit functions; dataset clipping requires a separate filter. / Bu arayüz örtük fonksiyonları değerlendirir; veri seti kesmek için ayrı filtre gerekir.

## Dataset clipping / Veri seti kesme

`vtkTableBasedClipDataSet` accepts a `vtkUnstructuredGrid` in this binding and returns a `vtkUnstructuredGrid`. It can clip by an implicit function or a selected point scalar array. / Bu binding yapılandırılmamış ağ girdisi ve çıktısı destekler. Örtük fonksiyon veya seçilen nokta skaler dizisiyle kesme yapılabilir.

```fortran
! With an existing inputGrid and a configured plane:
call clip%New()
call clip%SetInputData(inputGrid)
call clip%SetClipFunction(plane)
call clip%SetValue(0.0_rp)
call clip%InsideOutOff()
call clip%Update()
call clip%GetOutput(outputGrid)
```

Declare `clip` as `type(vtkTableBasedClipDataSet)` from `vtkTableBasedClipDataSet_m`. `InsideOutOff` keeps the positive side at zero offset; `InsideOutOn` keeps the opposite side. Boundary points can appear in both results. / Sıfır ofsette pozitif tarafı korumak için `InsideOutOff`, karşı taraf için `InsideOutOn` kullanılır. Sınır noktaları iki sonuçta da bulunabilir.

The filter retains the input and implicit function. `GetOutput` returns a retained reference, not a deep copy; subsequent updates may modify that output. / Filtre girdiyi ve örtük fonksiyonu referansla tutar. `GetOutput` derin kopya değil, sahip olunan referans döndürür; sonraki güncellemeler çıktıyı değiştirebilir.

For scalar clipping without an implicit function, use `SetInputArrayToProcess(0,0,0,FIELD_ASSOCIATION_POINTS,name)` and `SetValue`. / Örtük fonksiyon kullanılmadığında nokta skaler dizisini bu metotla seçin ve eşik değerini ayarlayın.

## General dataset clipping / Genel veri seti kesme

`vtkClipDataSet` (module `vtkClipDataSet_m`) offers the same basic ForVtk clipping interface shown above. The current binding accepts and returns `vtkUnstructuredGrid`. Unlike the table-based filter, it may subdivide cells into simplices. / Aynı temel kesme arayüzünü sunar. Mevcut binding yapılandırılmamış ağ girdisi ve çıktısı kullanır. Tablo tabanlı filtreden farklı olarak hücreleri simplekslere bölebilir.

Use `type(vtkClipDataSet) :: clip` in the example above. The implicit function and output reference ownership rules are the same. / Yukarıdaki örnekte filtre tipini `vtkClipDataSet` olarak değiştirin. Örtük fonksiyon ve çıktı referansı sahipliği kuralları aynıdır.

## Polygonal clipping / Poligonal kesme

`vtkClipPolyData` (module `vtkClipPolyData_m`) accepts and returns `vtkPolyData`. Its basic clipping methods and ownership rules match the other clip filters. / `vtkPolyData` girdisi ve çıktısı kullanır. Temel kesme metotları ve nesne sahipliği kuralları diğer kesme filtreleriyle aynıdır.

## Box and sphere / Kutu ve küre

`vtkBox_m` provides `vtkBox` with `New`, `SetBounds` and `GetBounds` (six `real(rp)` values ordered xmin, xmax, ymin, ymax, zmin, zmax). `vtkSphere_m` provides `vtkSphere` with `New`, `SetCenter`, `GetCenter`, `SetRadius`, `GetRadius`. Both inherit `Delete`, `FunctionValue` and `FunctionGradient`. / Her iki sınıf örtük fonksiyon temel sınıfından türetilir. Kutu sınırları altı, küre merkezi üç bileşenli dizidir; yarıçap skalerdir.

Both functions are negative inside and positive outside. The sphere function is squared distance from the center minus squared radius, not signed distance. Use `InsideOutOn` to retain the interior at zero clip value. / Her iki fonksiyon içeride negatif, dışarıda pozitiftir. Küre fonksiyonu işaretli uzaklık değildir; merkezden uzaklığın karesinden yarıçapın karesi çıkarılır. Sıfır kesme değerinde iç bölgeyi korumak için `InsideOutOn` kullanın.

## Cylinder / Silindir

`vtkCylinder_m` provides `vtkCylinder` with `New`, `SetCenter`, `GetCenter`, `SetAxis`, `GetAxis`, `SetRadius`, `GetRadius`. Center and axis use three-element `real(rp)` arrays; radius is scalar. The cylinder is infinite along its axis. Its function is squared perpendicular distance minus squared radius. / Merkez ve eksen üç bileşenli dizidir; yarıçap skalerdir. Silindir ekseni boyunca sonsuzdur. Fonksiyon, eksene dik uzaklığın karesinden yarıçapın karesinin çıkarılmasıdır.

## Boolean implicit functions / Birleşik örtük fonksiyonlar

`vtkImplicitBoolean_m` provides `vtkImplicitBoolean`. Add or remove implicit functions using `AddFunction` and `RemoveFunction`; select the operation with `SetOperationType` or its native convenience methods. The first function is the base of a difference. The collection retains references to its members. Avoid cyclic compositions. / Örtük fonksiyonları ekleyip çıkarabilir, birleşim, kesişim, fark veya mutlak değerlerin minimumu işlemini seçebilirsiniz. Fark işleminde ilk fonksiyon temel bölgedir. Koleksiyon üyelerinin referanslarını tutar. Döngüsel bileşimlerden kaçının.

## Complementary outputs / Tamamlayıcı çıktılar

Enable `GenerateClippedOutputOn()` before `Update()` and retrieve the complementary output with `GetClippedOutput`. Both outputs are retained references, not deep copies. `GenerateClipScalarsOn()` requests scalars from the implicit function; a clip function must be supplied. / `Update()` öncesinde ikinci çıktıyı etkinleştirin. Her iki çıktı da derin kopya değil, sahip olunan referanstır. Kesme skalerleri için örtük fonksiyon sağlanmalıdır.

## Filter options / Filtre seçenekleri

`UseValueAsOffset` is available on both dataset filters; `GenerateClipPointTypes` on vtkTableBasedClipDataSet and `StableClipNonLinear` on vtkClipDataSet. All three filters expose `OutputPointsPrecision` (0 single, 1 double, 2 default). / Her üç filtre çıktı koordinat hassasiyetini destekler; diğer seçenekler ilgili native filtreye özgüdür.

## Native VTK limitation / Native VTK sınırlaması

In the tested VTK 9.6 scalar-clipping case, `vtkClipDataSet` may return a complementary output without PointData arrays. For both sides with point scalars, run independent filters with opposite `InsideOut` settings and retrieve their primary outputs. Complementary outputs may contain unused points; inspect cell connectivity when checking geometric bounds. / Test edilen VTK 9.6 skaler kesme durumunda `vtkClipDataSet` tamamlayıcı çıktısında PointData dizileri bulunmayabilir. Her iki tarafın nokta skalerleri için ters `InsideOut` ayarlarıyla bağımsız filtreler çalıştırın ve ana çıktıları alın. Geometrik sınır kontrolünde hücre bağlantılarını kullanın; tamamlayıcı çıktıda kullanılmayan noktalar bulunabilir.

## Examples / Örnekler

Run the CMake-built examples from the source root (adjust build directory as needed). / CMake ile derlenen örnekleri kaynak kökünden çalıştırın (derleme dizinini gerektiğinde değiştirin).

```powershell
.\build\bin\Release\example_clip.exe
.\build\bin\Release\example_clip_geometry.exe box
.\build\bin\Release\example_clip_geometry.exe sphere
.\build\bin\Release\example_clip_geometry.exe cylinder
.\build\bin\Release\example_clip_geometry.exe boolean
```

The two viewports use the same scalar range and parallel scale. Curved boundaries are approximated by the mesh. / İki görünüm aynı skaler aralığı ve paralel ölçeği kullanır. Eğrisel sınırlar ağ ile yaklaşık temsil edilir.
