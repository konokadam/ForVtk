# Development log / Geliştirme kaydı

Historical patch notes; later runtime evidence supersedes pending statuses. / Tarihsel yama notları; sonraki test kanıtları bekleyen durumları geçersiz kılar.

## docs/BG-01_BACKGROUND_INVENTORY.md

# BG-01 — Background source and binding inventory

Baseline: v0.1.4-beta, commit `f2533b77894d9386e83161b59c956a78c0a3af13`.
Archive: 340 entries, CRC check PASS, embedded Git commit matches.
SHA-256: `2c789c0ec26c983d3566a7ebf9bd22680d0057ceafba94ff040658a57527f57a`.

## Source findings / Kaynak bulguları

- `src/vtkRenderer_m.f90`: only public background operation is scalar `SetBackground(r,g,b)`; declaration line 11, C interface line 36, implementation line 66. Public and ABI arguments use `c_double`.
- `src/vtkRenderer_bridge.cpp`: line 25 exports `vtkRenderer_SetBackground`, calls native renderer after null check.
- No `vtkViewport` module in baseline. No other public background or gradient binding found.
- Existing examples and specialized rendering bridges set solid background colors; these are not additional public bindings.
- `src/vtk_precision_m.f90`: rp=real64, ip=int32, id=int64; `ForVtkPrecision_m` reexports these.
- Both renderer files registered in root CMakeLists.txt and respective native Visual Studio projects. Code::Blocks uses `build_libraries.ps1` with MSBuild bridge and `gnu_fortran_sources.txt` (renderer module present).
- FBS specification is 1.0-draft.2, approval pending; distinguish accepted principles from proposals.

## Candidate scope / Aday kapsam

Preserve existing scalar setter and ABI. Investigate RGB array setter, GetBackground, Set/GetBackground2, Set/GetGradientBackground, GradientBackgroundOn/Off, Set/GetGradientMode, Set/GetBackgroundAlpha. Native overloads, enum names/values, return types and alpha precision require installed VTK 9.6 header verification. Proposed public color precision rp, private ABI c_double for native double colors. Do not assume alpha has the same native type. No new procedural facade or source hierarchy. No source changes in BG-01.

## Remaining gate / Kalan kontrol

Run the installed-header inventory script, review full declarations and macros, then finalize BG-02 design. No compilation or runtime certification has been performed. Static baseline inventory PASS; native API verification pending.


---

## docs/BG-02_BACKGROUND_BINDING_DESIGN.md

# BG-02 — Background binding design / Binding tasarımı

Baseline: f2533b77894d9386e83161b59c956a78c0a3af13 (v0.1.4-beta).
BG-01 native inventory: VTK 9.6.20260607; all four embedded header SHA-256 values verified.

## Scope / Kapsam
18 native method names on vtkRenderer (inherited from vtkViewport):
- SetBackground, GetBackground, SetBackground2, GetBackground2
- SetGradientBackground, GetGradientBackground, GradientBackgroundOn, GradientBackgroundOff
- SetGradientMode, GetGradientMode
- SetBackgroundAlpha, GetBackgroundAlpha, GetBackgroundAlphaMinValue, GetBackgroundAlphaMaxValue
- SetDitherGradient, GetDitherGradient, DitherGradientOn, DitherGradientOff

Texture, environmental ray-tracing colors and renderer layering are outside this color/gradient increment.

## Contract / Sözleşme
RGB setters: three real(rp) scalars or rank-one length-three array under the same generic name. RGB getters: array-valued function returning a copy; native output-argument overloads deferred because Fortran generic bindings cannot mix functions and subroutines. No borrowed pointer exposed. Alpha uses real(rp); native double clamp [0,1], default 0. Boolean public logical, private logical(c_bool), C++ bool. Enum public integer(ip), private integer(c_int), C++ static_cast<vtkViewport::GradientModes>. Valid enum inputs 0..3; invalid inputs must not silently change renderer state; error policy to be checked against existing project conventions before implementation. Constants exported from vtkRenderer_m with original names:
- VTK_GRADIENT_VERTICAL = 0
- VTK_GRADIENT_HORIZONTAL = 1
- VTK_GRADIENT_RADIAL_VIEWPORT_FARTHEST_SIDE = 2
- VTK_GRADIENT_RADIAL_VIEWPORT_FARTHEST_CORNER = 3

Use existing vtk_precision_m; explicit conversions at private ABI boundary. Preserve existing vtkRenderer_SetBackground(void*,double,double,double) symbol. Existing default rp=real64 callers remain source compatible. Alternate rp requires rebuilding and callers using rp. No new source file for library; extend src/vtkRenderer_m.f90 and src/vtkRenderer_bridge.cpp. No source or build changes in this design patch.

## Acceptance / Kabul
BG-03: RGB scalar/array setters, independent getter copies, existing ABI and examples regression. BG-04: all four enum values, boolean setter/getter and on/off, dither default and toggles. BG-05: alpha default, min/max, clamp both ends. BG-06/07: visual tests for solid and all four gradient modes; non-square viewport; no claim of desktop transparency from alpha alone. BG-08: CMake, native VS and Code::Blocks/GFortran compile/link/runtime. BG-09: bilingual API documentation and release preparation.

Status: native header inspection complete; design proposed; no compilation or runtime validation yet.

## Native evidence SHA-256
- vtkViewport.h: 16b9853c1782a8451181bbb1078a67ee19b4c9956ec8e0c137b367c8a676cd85
- vtkRenderer.h: d444261d692ecd60643b1cfb247a224744ba2963b76ea34f292a78133f1b737e
- vtkVersionMacros.h: 7cae54aed738093781ecd09f839587c0554e132b5b4c12980fd60a03a44394e9
- vtkSetGet.h: d9440dbdb80cd80fe8c4f2f73a0ac798b730054ec14d90b18c9faa5d0609477f


---

## docs/BG-03_BACKGROUND_RGB.md

# BG-03 — RGB binding
Baseline: f2533b77894d9386e83161b59c956a78c0a3af13.
Four public names, six call forms. Existing C ABI preserved. Public real(rp), private double. Getter copies; null handles return zero RGB, setters no-op. No new library compilation units. CMake test added; native VS and GNU build/runtime validation deferred to BG-08. Gradient, alpha and dither unchanged. Default rp source compatibility preserved; alternate rp callers must use matching kind. Native build not verified here.


---

## docs/BG-04_BACKGROUND_GRADIENT.md

# BG-04 — Gradient / Gradyan
Extends the BG-03 tested patch with ten native method names and four enum constants. Public logical and integer(ip); private logical(c_bool) and integer(c_int). Native C++ bool and scoped enum. Invalid enum values are ignored without changing state; null handle getters return false or -1 for mode. Existing RGB ABI retained. Compile-time assertions check native enum values. No new library source files. CMake test checks defaults, toggles, all modes, invalid values, RGB independence and deleted handles. Visual rendering and native VS/GFortran integration remain pending.


---

## docs/BG-05_BACKGROUND_ALPHA.md

# BG-05 — Background alpha and boolean ABI warning correction

BG-04 FIX1: Windows CMake Release RGB and gradient tests passed; ifx emitted two #5472 warnings. BG-05 preserves existing bool ABI exports and adds integer setter adapters (0/1) for the private Fortran interface. Public logical arguments and bool getter interfaces are unchanged. No compiler-specific flags are required by this design.

Alpha: four native methods, public real(rp), private double ABI. Native VTK clamps values to [0,1]. Null handle setters do nothing; all alpha getters return zero on null handles (including max getter). This is a fallback, not a native range for a valid object.

Tests: defaults, bounds, clamping, independent RGB/gradient state, deleted handle, RGB and gradient regression. Native compilation, warning elimination, rendering and other build systems remain unverified.


---

## docs/BG-06_BACKGROUND_EXAMPLE.md

# BG-06 Background example

Run example_background with mode 0 (solid), 1 (vertical), 2 (horizontal), 3 (radial side), 4 (radial corner). Optional second argument 0/1 disables/enables dithering. Close each window before proceeding. Alpha is 1 for consistent opaque rendering. Visual inspection is required; render return is not a pixel-level test. Native VS and Code::Blocks integration deferred to BG-08.


---

## docs/BG-07_BACKGROUND_VISUAL_TEST.md

# BG-07 Background visual regression — FIX4

Run `python -S tools/bg07_check_screenshots.py screenshots.zip --output bg07_evidence.json`. No third-party packages required. The five original screenshot checks and thresholds are retained. The PNG reader supports non-interlaced 8-bit RGB/RGBA only; alpha is ignored, as in the original RGB conversion. This is a screenshot-specific test, not a general PNG library or framebuffer capture. Unsupported PNGs fail explicitly.

Validated against the supplied five screenshots with Python -S. Local Windows execution remains to be verified. No library or build configuration changes.

Historical note: subsequent Windows screenshot validation passed.

---

## docs/REF-02_REFLECTION_BASIC.md

# REF-02
Native vtkReflectionFilter, unstructured-grid input/output only. 26 public methods including inherited Delete; 12 new C exports. Convenience methods delegate to native setters. Native runtime pending. Expected exports 388. IDE library integration deferred to REF-07. CMake based on TH-06 validated patch; no ISO changes.


---

## docs/REF-03_REFLECTION_PLANES.md

# REF-03 — Reflection planes

Tests all nine native plane selectors with asymmetric bounds and a nonzero center, checks coordinate multisets, point/cell counts and CopyInput toggles. No binding or ABI changes. Native execution pending. Topology and array transforms remain separate tests.


---

## docs/REF-04_REFLECTION_INTEGRITY.md

# REF-04 — Reflection integrity
Two tetrahedra sharing a face; six cases (X/Y/Z, copy on/off). Check point and cell scalar identity, unique point mapping, connectivity, signed volume and output lifetime after filter deletion. No bridge or ABI changes. Native validation pending. CMake based on REF-03.


---

## docs/REF-05B_REFLECTION_ACTIVE.md

REF-05B: test active vectors, normals and tensors in PointData and CellData with FlipAllInputArrays off/on. Test-only native fixture activates attributes; no production API or ABI changes. Inactive six-component arrays remain unchanged when off. Native runtime validation pending.


---

## docs/REF-05_REFLECTION_FIELDS.md

REF-05: test ordinary signed double arrays with 3, 6 and 9 components on points and cells. FlipAllInputArrays off/on, all axes, CopyInputOn. Assumes original-first native output and symmetric tensor order xx yy zz xy yz xz. Active vectors/normals/tensors are not covered. Native execution pending.


---

## docs/TH-02_THRESHOLD_BASIC.md

# TH-02 — Basic Threshold binding
Native header verified. Initial scope: unstructured grid input, named array selection, update, retained output, lower/upper bounds and function selection. Invalid function values ignored; null getters return zero. Other datasets, nonempty scalar tests, component modes and IDE library manifests deferred to next patch. No IDE example projects. CMake based on BG06.


---

## docs/TH-03_THRESHOLD_DATA.md

# TH-03 — Threshold data regression
Three disjoint triangles with cell and point scalars 10, 20, 30. Tests inclusive cell Between, Lower, Upper, point Between and empty output. Checks cell/point counts and retained cell scalar values after filter deletion. Point scalars are constant per triangle; mixed-point semantics and point-array payload comparison are deferred. No library API changes. Both threshold tests share the DLL runtime output directory. Windows native execution pending. Tests assume default rp=real64 as existing vtkDoubleArray API uses c_double.


---

## docs/TH-04_THRESHOLD_OPTIONS.md

# TH-04 Threshold options

21 new methods; integer C ABI for logical values. Native clamping retained. Tests cover option readbacks and inverted cell selection. Mixed point values, vector component selection and output coordinate precision require further data tests. GetComponentModeAsString deferred.


---

## docs/TH-05A_THRESHOLD_SELECTION.md

# TH-05A — Selection regression

Eight cases: selected components 0/1, all/any components, all/any points, continuous range, inverted all points. Range [19,21]. Cell identifiers 10,20,30; point tuples [10,30,30], [20,20,20], [10,20,10]. Checks cell/point counts and cell identifiers after filter deletion. No library changes. Native build pending.


---

## docs/TH-05B_THRESHOLD_INTEGRITY.md

# TH-05B
Native GetDataType and GetComponentModeAsString; copied string, empty on invalid handle. Tests check triangle connectivity, coordinates, arrays, output ownership and precision 0/1/2 (float/double/default). Default input points are double. Mode strings are checked for nonempty distinct values and printed for review. Native execution pending. No IDE example changes.


---

## docs/TH-06_THRESHOLD_EXAMPLE.md

# TH-06 — Threshold example

Five tetrahedra carry CellData Temperature 10, 20, 30, 40, 50. Inclusive threshold [20,40] selects three cells. Both viewports use the same lookup table and scalar range [10,50]. Cameras reset independently; geometric zoom is not synchronized. The example adds the native scalar overload of vtkRenderer::SetViewport (private C double ABI, public rp). No separate IDE example projects are added. Export inventory must account for the new symbol in TH-07. Build and run example_threshold; close the interactive window to finish. Verify left five cells, right three, and identical scalar ranges. Native build and visual validation pending.


---

## docs/TH-07_BUILD_INTEGRATION.md

# TH-07 — Build integration / Derleme entegrasyonu

TR: Yalnızca kütüphane projeleri güncellendi. Yeni IDE örnek projeleri yok. vtkThreshold, vtkUnstructuredGrid modülünden sonra GNU listesine eklendi. FiltersCore zaten bağlı. Beklenen export: 322 + 19 Background + 33 Threshold + 1 Points + 1 Viewport = 376. Eski ABI sembolleri korunur. Threshold girdisi şu anda vtkUnstructuredGrid ile sınırlıdır. FBS-1.0 taslak ilkeleri esas alınmıştır; tam sertifikasyon iddia edilmez.

EN: Library projects only; no new IDE example projects. GNU source order places vtkThreshold after vtkUnstructuredGrid. FiltersCore already linked. Expected exports: 376, pending DLL verification. Threshold input currently limited to vtkUnstructuredGrid. FBS-1.0 draft principles applied; no full certification claimed.

Validation pending: full CMake regression, native VS build, exact DLL export parity, GNU module build and runtime tests.


---

## docs/TH-07_FIX1.md

# TH-07 FIX1

TR: GFortran OOP testi artık Code::Blocks bridge DLL çıktısını kullanır. 376 export kontrolü korunur. Native VS açma betiği process-local ExecutionPolicy Bypass ile çalıştırılmalıdır. Native derleme ve çalışma zamanı doğrulaması bekleniyor.

EN: The GNU OOP probe now uses the Code::Blocks bridge DLL. The 376-export gate is retained. Launch the native VS script with process-local ExecutionPolicy Bypass. Native build and runtime verification remain pending.

## Reflection integration

REF-06 PASS (user visual acceptance). REF-07 adds library source entries to native VS and Code::Blocks, expects 388 exports and 96 GNU sources. No IDE example entries. Runtime verification pending.

REF-07: native VS rebuild 9/9; CMake/VS/Code::Blocks export name parity 388; GNU 96 modules and general OOP probe PASS.

## Axis validation / Eksen doğrulaması (2026-12-03)

TR: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6,42 s; AXIS_VISUAL_OPTIONS_PASS. 3B örnek FIX3 ve 2B örnek FIX2 görsel PASS. Native VS Release x64 Rebuild 9/9, GNU 102 kaynak ve genel OOP/offscreen dört render modu PASS. CMake, native VS ve Code::Blocks DLL export isimleri 729/729 eşit.

EN: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6.42 s; AXIS_VISUAL_OPTIONS_PASS. 3D FIX3 and 2D FIX2 examples passed visual checks. Native VS Release x64 rebuild 9/9, GNU 102 sources and general OOP/offscreen four render modes passed. Exact export name parity: 729 across CMake, native VS and Code::Blocks.

TR: GNU testi Axis'e özel değildir; export eşitliği tam ABI doğrulaması değildir. Kamera/ölçek çağrıları smoke test kapsamındadır. Yön oklarının harfleri kapalıdır; bazı açılarda etiket örtüşmesi mümkündür. vtkCoordinate ve vtkCaptionActor2D kapsam dışıdır.

EN: GNU probe is not Axis-specific; export name parity is not full ABI validation. Camera/scale calls are smoke-tested. Direction captions are disabled; label overlap may occur at some angles. vtkCoordinate and vtkCaptionActor2D are out of scope.

## Polar axes (2026-12-04)

POLAR-01–07 completed; POLAR-08 library integration pending validation. No IDE tutorial projects added.

## Documentation consolidation / Dokümantasyon düzenlemesi (2026-12-04)

Historical guide snapshots before cleanup / Temizlik öncesi kılavuz kayıtları (historical, not current status / tarihsel, güncel durum değildir).

### BACKGROUND

#### Background

TR: Arka plan rengi, ikinci renk, gradyan, alfa ve dithering ayarları vtkRenderer üzerinden yapılır.

EN: Background color, second color, gradient, alpha and dithering are configured through vtkRenderer.

[Example / Örnek](../../examples/example_background.f90) · [Validation / Doğrulama](../VALIDATION.md) · [API](../CLASS_METHOD_MATRIX_TR_EN.md)

##### Visual validation / Görsel doğrulama

`python -S tools/bg07_check_screenshots.py screenshots.zip --output bg07_evidence.json`

TR: Üçüncü taraf paket gerekmez. Beş ekran görüntüsü kontrol edilir. PNG okuyucu yalnızca interlace olmayan 8 bit RGB/RGBA destekler; alfa yok sayılır. Genel PNG okuyucu veya framebuffer testi değildir.

EN: No third-party packages required. Five screenshots are checked. Only non-interlaced 8-bit RGB/RGBA PNG is supported; alpha is ignored. This is not a general PNG reader or framebuffer test.


### THRESHOLD

#### Threshold

TR: vtkThreshold seçilen nokta veya hücre dizisine göre bütün hücreleri seçer.

EN: vtkThreshold selects whole cells using a selected point or cell array.

[Example / Örnek](../../examples/example_threshold.f90) · [Validation / Doğrulama](../VALIDATION.md) · [API](../CLASS_METHOD_MATRIX_TR_EN.md)


### REFLECTION

#### Reflection

TR: vtkReflectionFilter ile X, Y, Z veya veri sınırlarına göre yansıma yapılır. Mevcut binding vtkUnstructuredGrid ile sınırlıdır.

EN: vtkReflectionFilter reflects across X, Y, Z or dataset bounds. The current binding is limited to vtkUnstructuredGrid.

[Example / Örnek](../../examples/example_reflection.f90) · [Validation / Doğrulama](../VALIDATION.md) · [API](../CLASS_METHOD_MATRIX_TR_EN.md)

##### Usage / Kullanım

```fortran
call filter%New()
call filter%SetInputData(input_grid)
call filter%SetPlaneToX()
call filter%SetCenter(0._rp)
call filter%CopyInputOn()
call filter%FlipAllInputArraysOn()
call filter%Update()
call filter%GetOutput(output_grid)
```

TR: CopyInputOff yalnız yansımayı üretir. Aktif vektör, normal ve tensörler FlipAllInputArraysOff iken de dönüşür. Aktif alan seçimi için public Fortran metotları henüz yoktur.

EN: CopyInputOff produces only the reflected mesh. Active vectors, normals and tensors are transformed even with FlipAllInputArraysOff. Public Fortran active-attribute selection methods are not yet available.

TR/EN: VTK 9.6, Windows IFX: 33/33 CTest PASS (2026-12-03); visual example accepted by user / görsel örnek kullanıcı tarafından onaylandı.

##### Plane modes / Düzlem seçenekleri

`SetPlaneToX/Y/Z` with `SetCenter` selects a custom plane; `SetPlaneToXMin/YMin/ZMin/XMax/YMax/ZMax` selects dataset bounds. / Özel düzlem için SetCenter, veri sınırları için Min/Max metotları kullanılır.

`GetOutput` retains the output reference independently of the filter. / Çıktı referansı filtre silindikten sonra korunur.

Native VS and GNU integration pending / Native VS ve GNU entegrasyonu doğrulama bekliyor.


### AXIS

#### Axis / Eksenler

##### vtkCubeAxesActor and vtkCamera

Initial native OOP binding: `New`, inherited `Delete`, `SetCamera`, `GetCamera`, `SetBounds`, `GetBounds`. Renderer exposes `GetActiveCamera` and accepts derived actors through `AddActor`. Bounds use six `real(rp)` values ordered xmin, xmax, ymin, ymax, zmin, zmax. Camera getters retain native references; returned wrappers own their reference. Bounds getters copy values.

İlk native OOP binding: kamera bağlantısı, altı elemanlı geometrik sınırlar ve renderer entegrasyonu. Kamera getter metotları bağımsız referans tutar; sınır dizisi kopyalanır. Grid, tick, delta ve görsel örnekler sonraki aşamalardadır.

Validation / Doğrulama: `test_cube_axes_basic` (PASS; 34/34 regression). IDE integration deferred until final axis integration.

##### Axis ranges, titles, units and labels / Eksen aralıkları, başlıklar, birimler ve etiketler

For X, Y and Z independently: `Set/GetXAxisRange` (and Y/Z), `Set/GetXTitle`, `Set/GetXUnits`, `Set/GetXLabelFormat` (and Y/Z). Ranges are two `real(rp)` values; bounds remain independent. String getters return allocatable character copies, not native pointers. Label formats use native VTK format strings.

Her eksen için aralık, başlık, birim ve etiket biçimi bağımsızdır. Getter metotları kopya döndürür. `test_cube_axes_ranges` checks all 12 setter/getter pairs and unchanged bounds; PASS; clean build 64/64, regression 35/35.


##### Grid and visibility / Grid ve görünürlük

Native boolean Set/Get/On/Off methods for each axis, label, major/minor tick, gridlines, inner gridlines and gridpolys. Public logical, private integer C ABI. Test covers all 21 properties; rendering and positioning pending.

Her eksen için 21 toplam görünürlük özelliği; native isimler korunur. Görsel doğrulama ve konumlandırma sonraki adımda.

##### Axis placement / Eksen konumlandırma

FlyMode (0–4), TickLocation (0–2), GridLineLocation (0–2) use native VTK constants. FlyMode and TickLocation include native convenience setters; GridLineLocation has only Set/Get. AXIS-04A: 36/36 CTest PASS. AXIS-04B runtime pending.

##### Text properties / Metin özellikleri

AXIS-04B: clean build 66/66; CTest 37/37 PASS.

`vtkTextProperty` exposes color, background color, opacity, background opacity, font size, bold, italic, shadow, orientation and line spacing. RGB getters copy into Fortran arrays. Axis-specific property getters and font family are deferred.

Metin rengi, arka plan rengi, opaklık, yazı boyutu, kalın, italik, gölge, yön ve satır aralığı desteklenir. Eksen bağlantısı ve yazı ailesi sonraki aşamaya bırakılmıştır. Native tests pending.

##### Axis text properties / Eksen metin özellikleri

`GetTitleTextProperty(axis, property)` and `GetLabelTextProperty(axis, property)` retain the native object; axis indices 0–2. / Native nesne referansı korunur; eksen indeksleri 0–2. Font family and horizontal/vertical justification use native setters and getters. / Yazı ailesi ve hizalama native metotlarla ayarlanır.

AXIS-05B: clean build 68/68; CTest 39/39 PASS.

##### Axis line and grid properties / Eksen ve grid özellikleri

Native Set/Get methods for X/Y/Z axis lines, gridlines, inner gridlines and gridpolys. Getters retain references. LineWidth uses public real(rp), private double ABI and native float conversion. Existing vtkProperty methods remain unchanged. Runtime and rendering validation pending.

X/Y/Z eksen, grid, iç grid ve grid yüzey özellikleri native Set/Get metotlarıyla erişilebilir. Getter referans sahipliğini korur. Çizgi kalınlığı native float türüne dönüştürülür.

##### vtkAxisActor

AXIS-05C: Windows clean build 69/69; CTest 40/40 PASS.

AXIS-06A adds native endpoints, bounds, camera, range and major/minor tick parameters.
Indexed MajorStart and DeltaMajor use native zero-based axis indices (0–2).
Setter/getter validation pending; rendered tick placement is not yet verified.

TR: Eksen uçları, aralık ve tick adımları native API ile ayarlanır. Görsel doğrulama bekliyor.


AXIS-06A: Windows clean build 70/70, CTest 41/41 PASS.
AXIS-06B: axis type, position, tick location, visibility and grid options; native validation pending.

AXIS-06B: clean build 71/71; CTest 42/42 PASS.
AXIS-06C: title, label format, text and line properties, native axis enums; validation pending.

##### Orientation axes / Yön eksenleri

AXIS-06C FIX3: 43/43 CTest PASS; legacy format `%.2f` becomes `{0:.2f}`.

AXIS-07A: vtkAxesActor length and normalized geometry parameters; renderer AddActor overload. Native vtkProp3D is not vtkActor. The wrapper uses vtkObjectHandle until a common prop hierarchy is available. Runtime validation pending.

TR: Yön eksenlerinin uzunluk ve normalize geometri ayarları; renderer AddActor overload. Çalışma zamanı doğrulaması bekleniyor.

AXIS-07A: clean build 73/73; targeted tests 11/11 PASS. Full regression pending.

AXIS-07A2: shaft/tip modes, radii, resolutions, label text and visibility, six retained properties. Custom geometry deferred. Runtime pending.

TR: Ok tipi, yarıçap, çözünürlük, etiket ve altı çizim özelliği eklendi. Özel geometri ve çalışma zamanı doğrulaması bekliyor.

###### 2D axis / İki boyutlu eksen

AXIS-07A2: 74 build targets, 12 axis tests and 45 regression tests passed.
AXIS-07B1: vtkAxisActor2D point, range, ruler, tick and visibility API; runtime validation pending.
TR: Nokta, aralık, cetvel, işaret ve görünürlük API eklendi; çalışma zamanı doğrulaması bekleniyor.

##### vtkAxisActor2D — text and formatting / Metin ve biçimlendirme

AXIS-07B1 FIX1: 46/46 CTest PASS. AXIS-07B2 adds title, format, font factors, text properties and adjusted range queries. Native runtime verification pending.

Başlık, etiket biçimi, yazı ölçekleri, metin özellikleri ve ayarlanmış aralık sorguları eklendi. Çalışma zamanı testi bekleniyor. Koordinat nesnesi binding kapsam dışıdır.

AXIS-07B2: 76 build targets, 14 axis tests and 47 regression tests PASS.

##### 3D example / 3B örnek

`example_axes_3d` demonstrates cube axes, independent tick spacing and world-origin direction arrows. Visual verification pending.

Küp eksenleri, bağımsız işaret aralıkları ve dünya orijinindeki yön okları gösterilir. Görsel doğrulama bekliyor.

AXIS-08A FIX3: 77 build targets and 47/47 regression tests passed; 3D render and shutdown completed. Direction captions remain disabled.

##### 2D example / 2B örnek

`example_axes_2d` demonstrates viewport axes, explicit ranges, major/minor ticks and text properties. Visual validation pending.

Ekran düzlemindeki eksenler, aralıklar, ana/ara işaretler ve metin özellikleri gösterilir. Görsel doğrulama bekleniyor.

AXIS-08B FIX2: visual PASS; both axes, major/minor ticks and external Y title verified; example compiled without warnings or errors and closed normally.

TR: 2B örnek görsel doğrulaması başarılı; Y başlığı grafik dışında.

AXIS-09A: adds getter round-trip checks for ambient, diffuse and label offset, and smoke calls for camera, axis scales, labels and screen size. Numerical camera and scale verification is not covered by this test. Runtime verification pending.

TR: Getter değer kontrolleri ve yeni görsel metotlar için temel çağrı testi eklendi; kamera ve ölçeklerin sayısal doğrulaması kapsam dışı.

##### Axis validation / Eksen doğrulaması (2026-12-03)

TR: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6,42 s; AXIS_VISUAL_OPTIONS_PASS. 3B örnek FIX3 ve 2B örnek FIX2 görsel PASS. Native VS Release x64 Rebuild 9/9, GNU 102 kaynak ve genel OOP/offscreen dört render modu PASS. CMake, native VS ve Code::Blocks DLL export isimleri 729/729 eşit.

EN: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6.42 s; AXIS_VISUAL_OPTIONS_PASS. 3D FIX3 and 2D FIX2 examples passed visual checks. Native VS Release x64 rebuild 9/9, GNU 102 sources and general OOP/offscreen four render modes passed. Exact export name parity: 729 across CMake, native VS and Code::Blocks.

TR: GNU testi Axis'e özel değildir; export eşitliği tam ABI doğrulaması değildir. Kamera/ölçek çağrıları smoke test kapsamındadır. Yön oklarının harfleri kapalıdır; bazı açılarda etiket örtüşmesi mümkündür. vtkCoordinate ve vtkCaptionActor2D kapsam dışıdır.

EN: GNU probe is not Axis-specific; export name parity is not full ABI validation. Camera/scale calls are smoke-tested. Direction captions are disabled; label overlap may occur at some angles. vtkCoordinate and vtkCaptionActor2D are out of scope.


### POLAR_AXIS

#### Polar Axis / Polar Eksenler

VTK 9.6: `vtkPolarAxesActor` (RenderingAnnotation). The Fortran type extends `vtkActor` and uses the existing renderer and camera bindings.

##### Basic API / Temel API

`New`, inherited `Delete`, `SetCamera`, `GetCamera`. The camera getter retains a VTK reference for the returned Fortran wrapper. / Kamera getter yordamı döndürülen Fortran nesnesi için VTK referansını korur.

`vtkRenderer%AddActor` accepts the derived type without a new bridge entry. / Mevcut renderer metodu yeni köprü yordamı olmadan kullanılabilir.

Validation / Doğrulama: `test_polar_axes_basic` checks creation, camera identity, renderer registration and camera lifetime. Native execution pending. / Native çalışma testi bekleniyor.

Radius, angle, grid, styling and visual examples are planned. / Yarıçap, açı, grid, stil ve görsel örnekler planlanmaktadır.

##### Geometry / Geometri

POLAR-02 basic runtime test passed on Windows. POLAR-03 adds Set/GetPole (3 values), Range (2 values), MinimumRadius, MaximumRadius, MinimumAngle and MaximumAngle (degrees). Public real arguments use `real(rp)`; private ABI uses C double. Geometry getter/setter regression pending.

Merkez, değer aralığı, yarıçap ve açı sınırları native VTK metotlarıyla ayarlanır. Açılar derece cinsindendir. Görsel doğrulama sonraki aşamadadır.

##### Grid and tick spacing / Grid ve bölüntü aralıkları

Requested axis counts use integer(id), corresponding to vtkIdType. Delta values use real(rp). Grid and matching options use logical. Requested counts and spacing are configuration values, not a guarantee of rendered tick counts. / İstenen eksen sayıları ve aralıklar yapılandırma değerleridir; çizilen bölüntü sayısını garanti etmez. Setter/getter test: test_polar_axes_grid; rendering validation pending.

##### Visibility / Görünürlük

POLAR-04: 51/51 CTest PASS (Windows, VTK 9.6, ifx).
POLAR-05A adds native Set/Get/On/Off for PolarAxisVisibility, PolarTitleVisibility, PolarLabelVisibility, PolarTickVisibility, AxisTickVisibility, AxisMinorTickVisibility, ArcTickVisibility, ArcMinorTickVisibility, RadialAxesVisibility, RadialTitleVisibility, PolarArcsVisibility, ArcTicksOriginToPolarAxis, RadialAxesOriginToPolarAxis. Runtime validation pending.

###### Labels and layout / Etiketler ve yerleşim

POLAR-05B adds native title, format, offsets, screen size, radial units and location settings. / Native başlık, format, ofset, ekran boyutu, açı birimi ve konum ayarları. Runtime validation pending.

##### Visual properties / Görsel özellikler

POLAR-05B: 53/53 CTest PASS (Windows, ifx/MSVC). POLAR-06A adds native Set/Get for five vtkProperty and four vtkTextProperty objects. Getters retain a native reference; setters ignore null handles. Runtime and visual verification pending.

Beş çizgi ve dört metin özelliği için native Set/Get eklendi. Getter nesne referansını korur; setter boş handle kabul etmez. Görsel doğrulama bekliyor.


##### Tick styling / Bölüntü biçimlendirme

POLAR-06A: native build and 54/54 regression PASS (2026-12-04).

POLAR-06B adds native Set/Get methods for major tick sizes, thicknesses, minor/major ratios, radius ratio and ellipse Ratio. Public real(rp), private C double. Setter/getter test PASS; rendered appearance is not yet validated.

Major tick boyutları, kalınlıkları, minor/major oranları, yarıçap oranı ve elips Ratio ayarları eklendi. Native çalışma zamanı PASS; görsel doğrulama bekleniyor.

##### Integrated example / Bütünleşik örnek

POLAR-06B FIX1: 86/86 build, 7/7 polar tests and 55/55 regression PASS (2026-12-04).

`examples/example_polar_axes.f90` compares a circular and elliptical 90-degree sector in separate viewports. Both use the same numeric range and requested spacing. Interactive rendering and visual acceptance are pending. / İki viewport içinde aynı aralık ve istenen bölüntülerle dairesel ve eliptik 90 derece sektör karşılaştırılır. Görsel doğrulama bekleniyor.

##### Visual acceptance / Görsel doğrulama

POLAR-07: Windows VTK 9.6 interactive example completed; circular and elliptical sectors, grid, ticks and labels visually accepted (2026-12-04). / Dairesel ve eliptik sektörler, grid, bölüntüler ve etiketler görsel PASS.

POLAR-08: native VS and Code::Blocks library integration added; expected 870 exports and 103 GNU sources. Verification pending. / Kütüphane entegrasyonu eklendi; doğrulama bekliyor.


### VALIDATION

#### Validation / Doğrulama

TR: Windows x64/ifx 2025.2.1/VTK 9.6: 24 örnek hedefi derlendi, 12 XML ve 6 ownership testi geçti; önceki beta paketinde 322 üretim ve 13 test export ismi doğrulandı. Önceki görsel ve veri doğrulamasında: altı öğretici veri testi, yedi metadata aralığı ve iki GUI doğrulaması geçti. Export isimleri tam ABI tip denetimi değildir. FBS-1.0 tam sertifikasyonu veya upstream kapsam yüzdesi iddia edilmez. VTI öğreticisi eksen hizalı; VTR/VTS sıfır başlangıçlı extent; VTM seçili yapraklar ve alanlar. Nonnumeric ve büyük int64 dizileri için kayıpsız genel karşılaştırma garanti edilmez. Temiz beta paketinde SDK kurulumu ve bağımsız consumer çalıştırması PASS; 12 XML ve 6 ownership testi de PASS.

EN: Windows x64/ifx 2025.2.1/VTK 9.6: 24 example targets built, 12 XML and 6 ownership tests passed; the earlier beta package verified 322 production and 13 test export names. Earlier visual and data validation passed six tutorial data checks, seven metadata ranges and two GUI checks. Export names are not full ABI signature verification. No complete FBS-1.0 certification or upstream coverage percentage is claimed. VTI tutorial is axis-aligned; VTR/VTS assume zero-start extents; VTM uses selected leaves and arrays. General lossless comparison of nonnumeric and large int64 arrays is not guaranteed. The clean beta package passed SDK installation and independent consumer execution from the clean beta package, along with 12 XML and 6 ownership tests.

##### Publication cleanup / Yayın temizliği

TR: 1 Aralık 2026: 56 üretim ABI sembolü yeniden adlandırıldı; eski isimler için uyumluluk aliasları sağlanmadı. Önceden derlenmiş uygulamalar yeniden derlenmelidir. Temiz derleme 43/43, XML 12/12 ve nesne sahipliği 6/6 geçti. Nihai doğrulamada 322 üretim ve 13 test export sayısı, altı öğretici veri testi ve GUI dönüşü, kontur/PVD görsel kontrolü, SDK kurulumu ve bağımsız tüketici derleme/çalıştırma testi başarılı oldu. Son regresyon 18/18 geçti. SDK çalışma zamanı tamamen izole edilmedi. [FBS-1.0 taslağı](../FBS-1.0_SPECIFICATION.md) tam uyumluluk sertifikası değildir.

EN: December 1, 2026: 56 production ABI symbols were renamed without compatibility aliases. Previously compiled applications must be rebuilt. Clean build 43/43, XML 12/12 and ownership 6/6 passed. Final validation passed the production (322) and test (13) export counts, six tutorial data checks and GUI returns, contour/PVD visual checks, SDK installation and independent consumer build/execution. The final regression passed 18/18 tests. The SDK runtime environment was not fully isolated. The [FBS-1.0 draft](../FBS-1.0_SPECIFICATION.md) is not a full compliance certification.

##### Background, Threshold and Reflection / Arka plan, eşik ve yansıma

TR: 3 Aralık 2026: Background ve Threshold için native VS ve GNU OOP kontrolü, 376 export eşitliği PASS. Reflect için Windows CMake/IFX 33/33 CTest PASS; beş Reflect testi ve kullanıcı görsel onayı PASS. Native VS 9/9, GNU 96 kaynak ve genel OOP testi PASS. Üç derleme altyapısında 388 export ismi eşit; isim eşitliği tam ABI doğrulaması değildir.

EN: December 3, 2026: Background and Threshold native VS and GNU OOP checks and 376-export parity passed. Reflection Windows CMake/IFX 33/33 CTest, five Reflection tests and user visual acceptance passed. Native VS rebuild 9/9, GNU 96 sources and general OOP probe passed. All three build systems have identical 388 export names; name parity is not full ABI validation.

##### Axis validation / Eksen doğrulaması (2026-12-03)

TR: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6,42 s; AXIS_VISUAL_OPTIONS_PASS. 3B örnek FIX3 ve 2B örnek FIX2 görsel PASS. Native VS Release x64 Rebuild 9/9, GNU 102 kaynak ve genel OOP/offscreen dört render modu PASS. CMake, native VS ve Code::Blocks DLL export isimleri 729/729 eşit.

EN: CMake/IFX 48/48 CTest (15 Axis, 12 XML), 6.42 s; AXIS_VISUAL_OPTIONS_PASS. 3D FIX3 and 2D FIX2 examples passed visual checks. Native VS Release x64 rebuild 9/9, GNU 102 sources and general OOP/offscreen four render modes passed. Exact export name parity: 729 across CMake, native VS and Code::Blocks.

TR: GNU testi Axis'e özel değildir; export eşitliği tam ABI doğrulaması değildir. Kamera/ölçek çağrıları smoke test kapsamındadır. Yön oklarının harfleri kapalıdır; bazı açılarda etiket örtüşmesi mümkündür. vtkCoordinate ve vtkCaptionActor2D kapsam dışıdır.

EN: GNU probe is not Axis-specific; export name parity is not full ABI validation. Camera/scale calls are smoke-tested. Direction captions are disabled; label overlap may occur at some angles. vtkCoordinate and vtkCaptionActor2D are out of scope.


### EXAMPLES

#### Examples / Örnekler

27 root build targets and one independent SDK consumer. / 27 ana derleme hedefi ve bir bağımsız SDK örneği. Run from source root; interactive examples prompt for options. / Kaynak kökünden çalıştırın; etkileşimli örnekler seçenekleri sorar.

[Six XML tutorials / Altı XML öğreticisi](../../examples/tutorials/README.md)

| Target | Source |
|---|---|
| `example_background` | [source](../../examples/example_background.f90) |
| `example_reflection` | [source](../../examples/example_reflection.f90) |
| `example_threshold` | [source](../../examples/example_threshold.f90) |
| `example_array_metadata` | [source](../../examples/example_array_metadata.f90) |
| `example_cell_contour_gui` | [source](../../examples/example_cell_contour_gui.f90) |
| `example_cell_to_point` | [source](../../examples/example_cell_to_point.f90) |
| `example_fbs_classes` | [source](../../examples/example_fbs_classes.f90) |
| `example_interactive_hotkeys` | [source](../../examples/example_interactive_hotkeys.f90) |
| `example_lookup_table` | [source](../../examples/example_lookup_table.f90) |
| `example_mesh_and_contour` | [source](../../examples/example_mesh_and_contour.f90) |
| `example_mixed_vtu_topology` | [source](../../examples/example_mixed_vtu_topology.f90) |
| `example_multicomponent_dataarray` | [source](../../examples/example_multicomponent_dataarray.f90) |
| `example_offscreen_render` | [source](../../examples/example_offscreen_render.f90) |
| `example_point_cell_coloring` | [source](../../examples/example_point_cell_coloring.f90) |
| `example_pvd_arrays` | [source](../../examples/example_pvd_arrays.f90) |
| `example_pvd_interactive_gui` | [source](../../examples/example_pvd_interactive_gui.f90) |
| `example_scalar_bar` | [source](../../examples/example_scalar_bar.f90) |
| `example_standard_arrays` | [source](../../examples/example_standard_arrays.f90) |
| `example_structured_vectors_cells` | [source](../../examples/example_structured_vectors_cells.f90) |
| `example_tetra_volume_contour` | [source](../../examples/example_tetra_volume_contour.f90) |
| `example_vtu_topology` | [source](../../examples/example_vtu_topology.f90) |

PVD examples require two distinct VTU paths with compatible Temperature arrays; use the tutorial input and its generated output. / PVD örnekleri uyumlu Temperature dizileri içeren iki farklı VTU yolu ister; öğretici girdi ve üretilen çıktıyı kullanın.

SDK consumer: [build instructions](../../README.md).

##### Axis examples / Eksen örnekleri

| Target | Source | Description / Açıklama |
|---|---|---|
| `example_axes_3d` | [source](../../examples/example_axes_3d.f90) | Cube axes, grid, independent ticks / Küp eksenleri, grid, bağımsız işaretler |
| `example_axes_2d` | [source](../../examples/example_axes_2d.f90) | Screen axes and external Y title / Ekran eksenleri ve dış Y başlığı |
| `example_polar_axes` | [source](../../examples/example_polar_axes.f90) | Circular and elliptical polar axes / Dairesel ve eliptik polar eksenler |

Both visually verified on Windows VTK 9.6; CMake tutorial targets only. / İkisi de Windows VTK 9.6 ortamında görsel olarak doğrulandı; yalnızca CMake öğretici hedefleri. See [AXIS.md](../AXIS.md).


Polar example visually accepted on Windows VTK 9.6; CMake only. See [POLAR_AXIS.md](../POLAR_AXIS.md).

## Polar integration closure / Polar entegrasyon kapanışı

2026-12-04: CMake, Code::Blocks and native VS export names match (870). GNU 103 sources and general OOP smoke test passed. Initial native VS comparison used an older DLL (729 exports); subsequent comparison passed. Full native VS solution build summary not supplied.

## Clip (2026-12-05)

CLIP-01–08: implicit functions, three filters, scalar and geometric integrity tests, plane and geometric examples, camera clipping range and parallel scale, three build routes. Native vtkClipDataSet complementary PointData limitation retained without bridge workaround. CLIP-09 consolidates user documentation. / Native davranış korunmuş, kullanıcı dokümanları birleştirilmiştir.

## Slice (2026-12-05)

SLICE-01–08: native vtkCutter binding, options, geometry and ownership tests, single and directional section examples, visual acceptance and three-build-route export parity. SLICE-09 consolidates documentation. 980 exports, 113 GNU sources, 78/78 CTest. See [SLICE.md](../SLICE.md) and [TEST_EVIDENCE.md](TEST_EVIDENCE.md). Slice remains unreleased. Next: VIEW-01 (Set View Direction); Isovolume remains deferred.

## Camera directions (2026-12-05)

VIEW-01–08 completed: camera vectors, projection, eight fixed and interactive directions, keyboard adapters, event consumption, corrected test fixture and export parity. VIEW-09 consolidates documentation. 82/82 CTest, 1000 exports, 113 GNU sources. See [CAMERA.md](../CAMERA.md). Unreleased; proposed next release v0.1.6-beta. Isovolume remains deferred.

## Release preparation (2026-12-05)

REL-02B/02C: integer character codes at callback ABI boundary resolve GNU failure; ifx and GNU tests PASS. REL-03 prepares v0.1.6-beta metadata and bilingual notes. PVD helper IDE parity remains a documented limitation; Isovolume deferred.
