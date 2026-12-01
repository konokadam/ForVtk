<p align="center">
  <img src="assets/ForVtk.webp" alt="ForVtk logo" width="720">
</p>

English | [Türkçe](docs/README_TR.md)

# ForVtk v0.1.2-beta

Fortran object-oriented bindings for VTK 9.6. Native VTK class and method names are preferred; ForVtk-prefixed helpers are project-specific. [Türkçe](docs/README_TR.md).

## About VTK

ForVtk is an independent Fortran binding for the Visualization Toolkit (VTK), an open-source library for scientific visualization, image processing, and computational geometry. It is not an official component of VTK or Kitware.

- [Official website](https://vtk.org/)
- [Source code repository](https://gitlab.kitware.com/vtk/vtk)
- [Downloads](https://vtk.org/download/)
- [Documentation](https://docs.vtk.org/)
- [C++ API reference (nightly)](https://vtk.org/doc/nightly/html/)
- [Examples](https://examples.vtk.org/)

The nightly API reference may differ from the validated VTK 9.6 release.

## Features

- Object-oriented Fortran API, prioritizing native VTK class and method names.
- Serial XML reading and writing: VTU, VTP, VTR, VTS, VTI and VTM.
- Geometry, topology, PointData and CellData access; extraction of selected fields into Fortran arrays and independent dataset reconstruction.
- Mesh, contour, scalar bar, lookup table, interactive visualization and PVD time-series examples.
- 24 main example targets and one independent SDK consumer.

## VTK named constants

Six modules expose 231 VTK 9.6 constants as public Fortran integer parameters. Their values have been checked against native C++ headers and through the installed SDK.

| Module | Constants |
|---|---:|
| `vtkCellType_m` | 67 |
| `vtkType_m` | 86 |
| `vtkDataObject_m` | 20 |
| `vtkDataSetAttributes_m` | 28 |
| `vtkMapper_m` | 18 |
| `vtkProperty_m` | 12 |

```fortran
use vtkCellType_m, only: VTK_TETRA
use vtkMapper_m, only: VTK_SCALAR_MODE_USE_POINT_FIELD_DATA
use vtkProperty_m, only: VTK_SURFACE
```

See [VTK constants](docs/VTK_CONSTANTS.md) for details. Use selective `use, only:` imports to avoid name collisions. This list does not represent complete VTK enum or method coverage.

## Library architecture

The Fortran application uses the compiler-specific `forvtk_fortran.lib` static library and `.mod` files. The C++ bridge uses `forvtk.dll` and its import library to access separately installed VTK libraries. The validated configuration is CMake + Visual Studio + Intel ifx, Release x64.

## Requirements and build

Windows x64, Visual Studio 2022 with C++ tools, Intel ifx 2025.2.x, CMake 3.24+, and compatible MSVC-built VTK 9.6 with the components requested in CMakeLists.txt. Use an initialized Intel/Visual Studio environment and adjust paths. Run from the source root. VTK and compiler runtime DLLs must be obtained separately.

```powershell
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DVTK_DIR="C:/Program Files (x86)/VTK/lib/cmake/vtk-9.6" -T "fortran=ifx" -DFORVTK_ENABLE_RELEASE_INSTALL=ON
cmake --build build --config Release
$env:Path = "$PWD\build\bin\Release;C:\Program Files (x86)\VTK\bin;" + $env:Path
ctest --test-dir build -C Release --output-on-failure
.\build\bin\Release\example_unstructured_grid.exe examples/tutorials/data/unstructured_grid.vtu output.vtu nogui
cmake --install build --config Release --prefix "$PWD/sdk"
cmake -S examples/sdk_consumer -B consumer-build -G "Visual Studio 17 2022" -A x64 -T "fortran=ifx" -DCMAKE_PREFIX_PATH="$PWD/sdk"
cmake --build consumer-build --config Release
$env:Path = "$PWD\sdk\bin;C:\Program Files (x86)\VTK\bin;" + $env:Path
.\consumer-build\Release\forvtk_installed_sdk_smoke.exe
```

## Scope and limitations

Serial XML VTU, VTP, VTR, VTS, VTI and VTM read/write. Six tutorials extract selected arrays into Fortran, rebuild, write and reload; use `gui` for visualization. See [tutorials](examples/tutorials/README.md), [example guide](docs/EXAMPLES.md), [source inventory](docs/CLASS_METHOD_MATRIX_TR_EN.md) and [validation](docs/VALIDATION.md). The installed SDK is Windows Release and compiler-specific; use compatible ifx module files. Linux/GFortran and other configurations are not certified. Legacy and parallel formats are outside the validated release scope. VTK indices are zero-based. MIT license applies to original ForVtk contributions; see third-party notices.

## Fortran Binding Standard (FBS-1.0)

ForVtk has been developed with the aim of adhering, as closely as practicable, to the **Fortran Binding Standard (FBS-1.0)**, a proposed specification for consistent and semantically faithful Fortran bindings for C and C++ libraries. It emphasizes native API naming, object-oriented design, interoperability, ownership and lifetime semantics.

The [FBS-1.0 specification](docs/FBS-1.0_SPECIFICATION.md) is included as an open technical reference for developers of other Fortran bindings. Both ForVtk and FBS-1.0 are evolving; full compliance with all provisions of the draft is not claimed.

## Acknowledgments and AI-assisted development

ForVtk was developed with the assistance of ChatGPT (OpenAI), including contributions to architecture, Fortran bindings, C++ interoperability, code generation, debugging, testing and documentation. The project maintainer directs the objectives, design decisions, technical requirements, validation and release management.
