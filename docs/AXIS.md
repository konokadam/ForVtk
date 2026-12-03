# Axis / Eksenler

## vtkCubeAxesActor and vtkCamera

Initial native OOP binding: `New`, inherited `Delete`, `SetCamera`, `GetCamera`, `SetBounds`, `GetBounds`. Renderer exposes `GetActiveCamera` and accepts derived actors through `AddActor`. Bounds use six `real(rp)` values ordered xmin, xmax, ymin, ymax, zmin, zmax. Camera getters retain native references; returned wrappers own their reference. Bounds getters copy values.

İlk native OOP binding: kamera bağlantısı, altı elemanlı geometrik sınırlar ve renderer entegrasyonu. Kamera getter metotları bağımsız referans tutar; sınır dizisi kopyalanır. Grid, tick, delta ve görsel örnekler sonraki aşamalardadır.

Validation / Doğrulama: `test_cube_axes_basic` (PASS; 34/34 regression). IDE integration deferred until final axis integration.

## Axis ranges, titles, units and labels / Eksen aralıkları, başlıklar, birimler ve etiketler

For X, Y and Z independently: `Set/GetXAxisRange` (and Y/Z), `Set/GetXTitle`, `Set/GetXUnits`, `Set/GetXLabelFormat` (and Y/Z). Ranges are two `real(rp)` values; bounds remain independent. String getters return allocatable character copies, not native pointers. Label formats use native VTK format strings.

Her eksen için aralık, başlık, birim ve etiket biçimi bağımsızdır. Getter metotları kopya döndürür. `test_cube_axes_ranges` checks all 12 setter/getter pairs and unchanged bounds; PASS; clean build 64/64, regression 35/35.


## Grid and visibility / Grid ve görünürlük

Native boolean Set/Get/On/Off methods for each axis, label, major/minor tick, gridlines, inner gridlines and gridpolys. Public logical, private integer C ABI. Test covers all 21 properties; rendering and positioning pending.

Her eksen için 21 toplam görünürlük özelliği; native isimler korunur. Görsel doğrulama ve konumlandırma sonraki adımda.

## Axis placement / Eksen konumlandırma

FlyMode (0–4), TickLocation (0–2), GridLineLocation (0–2) use native VTK constants. FlyMode and TickLocation include native convenience setters; GridLineLocation has only Set/Get. AXIS-04A: 36/36 CTest PASS. AXIS-04B runtime pending.

## Text properties / Metin özellikleri

AXIS-04B: clean build 66/66; CTest 37/37 PASS.

`vtkTextProperty` exposes color, background color, opacity, background opacity, font size, bold, italic, shadow, orientation and line spacing. RGB getters copy into Fortran arrays. Axis-specific property getters and font family are deferred.

Metin rengi, arka plan rengi, opaklık, yazı boyutu, kalın, italik, gölge, yön ve satır aralığı desteklenir. Eksen bağlantısı ve yazı ailesi sonraki aşamaya bırakılmıştır. Native tests pending.

## Axis text properties / Eksen metin özellikleri

`GetTitleTextProperty(axis, property)` and `GetLabelTextProperty(axis, property)` retain the native object; axis indices 0–2. / Native nesne referansı korunur; eksen indeksleri 0–2. Font family and horizontal/vertical justification use native setters and getters. / Yazı ailesi ve hizalama native metotlarla ayarlanır.

AXIS-05B: clean build 68/68; CTest 39/39 PASS.

## Axis line and grid properties / Eksen ve grid özellikleri

Native Set/Get methods for X/Y/Z axis lines, gridlines, inner gridlines and gridpolys. Getters retain references. LineWidth uses public real(rp), private double ABI and native float conversion. Existing vtkProperty methods remain unchanged. Runtime and rendering validation pending.

X/Y/Z eksen, grid, iç grid ve grid yüzey özellikleri native Set/Get metotlarıyla erişilebilir. Getter referans sahipliğini korur. Çizgi kalınlığı native float türüne dönüştürülür.

## vtkAxisActor

AXIS-05C: Windows clean build 69/69; CTest 40/40 PASS.

AXIS-06A adds native endpoints, bounds, camera, range and major/minor tick parameters.
Indexed MajorStart and DeltaMajor use native zero-based axis indices (0–2).
Setter/getter validation pending; rendered tick placement is not yet verified.

TR: Eksen uçları, aralık ve tick adımları native API ile ayarlanır. Görsel doğrulama bekliyor.


AXIS-06A: Windows clean build 70/70, CTest 41/41 PASS.
AXIS-06B: axis type, position, tick location, visibility and grid options; native validation pending.

AXIS-06B: clean build 71/71; CTest 42/42 PASS.
AXIS-06C: title, label format, text and line properties, native axis enums; validation pending.

## Orientation axes / Yön eksenleri

AXIS-06C FIX3: 43/43 CTest PASS; legacy format `%.2f` becomes `{0:.2f}`.

AXIS-07A: vtkAxesActor length and normalized geometry parameters; renderer AddActor overload. Native vtkProp3D is not vtkActor. The wrapper uses vtkObjectHandle until a common prop hierarchy is available. Runtime validation pending.

TR: Yön eksenlerinin uzunluk ve normalize geometri ayarları; renderer AddActor overload. Çalışma zamanı doğrulaması bekleniyor.

AXIS-07A: clean build 73/73; targeted tests 11/11 PASS. Full regression pending.

AXIS-07A2: shaft/tip modes, radii, resolutions, label text and visibility, six retained properties. Custom geometry deferred. Runtime pending.

TR: Ok tipi, yarıçap, çözünürlük, etiket ve altı çizim özelliği eklendi. Özel geometri ve çalışma zamanı doğrulaması bekliyor.

### 2D axis / İki boyutlu eksen

AXIS-07A2: 74 build targets, 12 axis tests and 45 regression tests passed.
AXIS-07B1: vtkAxisActor2D point, range, ruler, tick and visibility API; runtime validation pending.
TR: Nokta, aralık, cetvel, işaret ve görünürlük API eklendi; çalışma zamanı doğrulaması bekleniyor.

## vtkAxisActor2D — text and formatting / Metin ve biçimlendirme

AXIS-07B1 FIX1: 46/46 CTest PASS. AXIS-07B2 adds title, format, font factors, text properties and adjusted range queries. Native runtime verification pending.

Başlık, etiket biçimi, yazı ölçekleri, metin özellikleri ve ayarlanmış aralık sorguları eklendi. Çalışma zamanı testi bekleniyor. Koordinat nesnesi binding kapsam dışıdır.

AXIS-07B2: 76 build targets, 14 axis tests and 47 regression tests PASS.

## 3D example / 3B örnek

`example_axes_3d` demonstrates cube axes, independent tick spacing and world-origin direction arrows. Visual verification pending.

Küp eksenleri, bağımsız işaret aralıkları ve dünya orijinindeki yön okları gösterilir. Görsel doğrulama bekliyor.

AXIS-08A FIX3: 77 build targets and 47/47 regression tests passed; 3D render and shutdown completed. Direction captions remain disabled.

## 2D example / 2B örnek

`example_axes_2d` demonstrates viewport axes, explicit ranges, major/minor ticks and text properties. Visual validation pending.

Ekran düzlemindeki eksenler, aralıklar, ana/ara işaretler ve metin özellikleri gösterilir. Görsel doğrulama bekleniyor.

AXIS-08B FIX2: visual PASS; both axes, major/minor ticks and external Y title verified; example compiled without warnings or errors and closed normally.

TR: 2B örnek görsel doğrulaması başarılı; Y başlığı grafik dışında.

AXIS-09A: adds getter round-trip checks for ambient, diffuse and label offset, and smoke calls for camera, axis scales, labels and screen size. Numerical camera and scale verification is not covered by this test. Runtime verification pending.

TR: Getter değer kontrolleri ve yeni görsel metotlar için temel çağrı testi eklendi; kamera ve ölçeklerin sayısal doğrulaması kapsam dışı.

## Axis validation / Eksen doğrulaması (2026-12-03)

TR: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6,42 s; AXIS_VISUAL_OPTIONS_PASS. 3B örnek FIX3 ve 2B örnek FIX2 görsel PASS. Native VS Release x64 Rebuild 9/9, GNU 102 kaynak ve genel OOP/offscreen dört render modu PASS. CMake, native VS ve Code::Blocks DLL export isimleri 729/729 eşit.

EN: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6.42 s; AXIS_VISUAL_OPTIONS_PASS. 3D FIX3 and 2D FIX2 examples passed visual checks. Native VS Release x64 rebuild 9/9, GNU 102 sources and general OOP/offscreen four render modes passed. Exact export name parity: 729 across CMake, native VS and Code::Blocks.

TR: GNU testi Axis'e özel değildir; export eşitliği tam ABI doğrulaması değildir. Kamera/ölçek çağrıları smoke test kapsamındadır. Yön oklarının harfleri kapalıdır; bazı açılarda etiket örtüşmesi mümkündür. vtkCoordinate ve vtkCaptionActor2D kapsam dışıdır.

EN: GNU probe is not Axis-specific; export name parity is not full ABI validation. Camera/scale calls are smoke-tested. Direction captions are disabled; label overlap may occur at some angles. vtkCoordinate and vtkCaptionActor2D are out of scope.
