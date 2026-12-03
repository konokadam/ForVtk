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
