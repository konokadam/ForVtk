# Slice — vtkCutter

Initial binding: New, SetInputData, SetCutFunction, SetValue, GetValue,
SetNumberOfContours, GetNumberOfContours, Update, GetOutput.
Contour indices are zero-based. SetNumberOfContours takes ip; the getter
returns id. Values use rp. GetOutput retains a native reference.
SetInputData accepts the six dataset wrapper types supported by the overloads.
The current ForVtk algorithm wrappers derive from vtkObjectHandle; no new
algorithm hierarchy is introduced. GetCutFunction and algorithm output-port
bindings are deferred until type-safe wrapper support is designed.

The CTest test_cutter_basic checks two sections, geometry, repeated output
acquisition and retained input, plane and output lifetimes. The visual
2304-hexahedron example is deferred to the visual stage.

## Native options

GenerateValues accepts either (count, lower, upper) or (count, range(2)).
GetValues(values) returns an independent allocatable rp array, including a
zero-sized array for zero contours. Fortran array positions are one-based;
SetValue and GetValue retain native zero-based contour indices.
GenerateTriangles and GenerateCutScalars expose logical setters/getters and
On/Off methods. SortBy exposes native integer constants and convenience
methods; GetSortByAsString maps the native enum to its header-defined string.
OutputPointsPrecision exposes SINGLE_PRECISION, DOUBLE_PRECISION and
DEFAULT_PRECISION. The options test checks configuration and contour values;
actual output geometry, scalar interpolation and precision are separate tests.

## Geometry and data regression

`test_cutter_geometry` cuts two disjoint unit hexahedra at x=0.25 and
x=0.75. It checks the four unit-area sections independently, triangle
and quadrilateral/polygon connectivity, linear Temperature interpolation,
per-input-cell Material propagation, single/double output point storage,
and retained output access after deleting the cutter. It uses the existing
public OOP API without adding exports. The basic test separately checks
input and implicit-function retention. The larger 2304-cell visual model
is reserved for the visual example.

## Visual section example

`example_slice_geometry` reuses the Clip example's conforming 24 x 12 x 8
hexahedral mesh (2304 cells, 2925 points, spacing 0.5). The plane x=6.25
produces 96 quadrilateral cells and is expected to have 117 shared points.
Both viewports use the original Temperature range [0,100], identical axes
and parallel scale 11. The right viewport uses a transparent full-mesh
actor for common camera framing and clipping bounds. Temperature depends
only on x, so this section has constant Temperature (about 52.0833).
Run with `--no-edges` to disable cell edges. The interactive example is
not registered as a CTest test.

## Multiple and directional sections

Run `example_slice_directions` with `multi-x` (default), `y`, or `z`,
optionally followed by `--no-edges`. The original mesh, scalar range, axes
and camera framing are unchanged. The program checks point positions,
cell/point counts and Temperature interpolation before rendering.
Expected cells/points: multi-x 288/351, y 192/225, z 288/325.
The three X planes are at 2.25, 6.25 and 10.25; Y is 3.25 and Z is 2.25.
Y and Z sections retain the full Temperature gradient.

## Usage / Kullanım

```powershell
.\build_slice02\bin\Release\example_slice_geometry.exe
.\build_slice02\bin\Release\example_slice_directions.exe multi-x
.\build_slice02\bin\Release\example_slice_directions.exe y
.\build_slice02\bin\Release\example_slice_directions.exe z
ctest --test-dir .\build_slice02 -C Release -R "^test_cutter_" --output-on-failure
```

TR: Slice hacmi kesip bir bölümünü tutan Clip işleminden farklı olarak kesit yüzeyi üretir. vtkPlane ve vtkCutter kullanılır; ayrı bir ForVtk Slice sınıfı yoktur. Örnekler CMake hedefleridir. GetCutFunction ve algoritma portları henüz bağlanmamıştır.

## Validation / Doğrulama

CMake/IFX Release x64: 78/78 CTest PASS (10.20 s), including test_cutter_basic, test_cutter_options and test_cutter_geometry. Visual input: 2304 hexahedra; single X section 96 cells/117 points; multi-X 288/351, Y 192/225, Z 288/325. All directional data checks and render completion passed. Single X and multi-X screenshots reviewed; Y and Z visuals accepted by the user. Both viewports report parallel scale 11 and final clipping range [17.1780257851377, 44.3000975827334]. Exact DLL export name parity: 980/980 against native VS and Code::Blocks. Code::Blocks MSVC bridge: zero warnings/errors; GNU 113 sources and general OOP/offscreen four-mode probe PASS. The GNU probe is not Cutter-specific; full native VS solution rebuild summary was not supplied. Export name parity is not full ABI validation.

See [validation](VALIDATION.md) and [test evidence](development/TEST_EVIDENCE.md).
