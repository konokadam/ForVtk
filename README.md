<p align="center">
  <img src="assets/ForVtk.webp" alt="ForVtk logo" width="720">
</p>

English | [Türkçe](docs/README_TR.md)

# ForVtk v0.1.7-beta

New in v0.1.7-beta: centralized public numeric kinds, cleaner examples, PVD precision regression and native IDE rebuild validation. See [precision and release notes](docs/RELEASE_NOTES_v0.1.7-beta.md).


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
- Solid and gradient backgrounds, threshold filtering, reflection, and 2D/3D axes. See [background](docs/BACKGROUND.md), [threshold](docs/THRESHOLD.md), [reflection](docs/REFLECTION.md) and [axes](docs/AXIS.md).
- Windows Release x64 validation: 82 CTest cases passed with ifx; GNU 113 sources, general OOP and camera/callback tests passed; 1000 matching DLL export names across three build routes.
- 36 main example targets and one independent SDK consumer.

New in v0.1.6-beta: [polar axes](docs/POLAR_AXIS.md), including circular and elliptical sectors, and [geometric and scalar clipping](docs/CLIP.md), [Slice](docs/SLICE.md), and [camera directions and keyboard callbacks](docs/CAMERA.md). See [validation](docs/VALIDATION.md) for validation results.

## Library architecture

The Fortran application uses the compiler-specific `forvtk_fortran.lib` static library and `.mod` files. The C++ bridge uses `forvtk.dll` and its import library to access separately installed VTK libraries. Both CMake and native Visual Studio projects support Intel ifx, Release x64.

## Visual Studio 2022 – Intel oneAPI (without CMake)

`ide/visual_studio/ForVtk.sln` contains three libraries and six XML tutorials. Install Visual Studio C++ tools, Intel ifx with Visual Studio integration, and MSVC-built VTK 9.6. Only Release x64 has been validated. CMake is not required for this route.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\ide\visual_studio\open_visual_studio.ps1
```

Select Release | x64, build the solution, set a tutorial as startup project and press Ctrl+F5. The script generates local launch settings. See the [Visual Studio build guide](docs/BUILD_VISUAL_STUDIO_TR_EN.md).

## Code::Blocks 25.03 – GNU Fortran (without CMake)

The nine-project workspace uses GFortran for the Fortran libraries and six XML tutorials, and MSVC/MSBuild for the C++ bridge to MSVC-built VTK 9.6. Intel ifx is not required for this route. Windows Release x64 with GFortran 15.2.0 has been tested.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\ide\codeblocks\open_codeblocks.ps1
```

Build the three libraries in order, then the tutorials. See the [Code::Blocks build guide](docs/BUILD_CODEBLOCKS_TR_EN.md).

## Requirements and build (CMake)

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

Serial XML VTU, VTP, VTR, VTS, VTI and VTM read/write. Six tutorials extract selected arrays into Fortran, rebuild, write and reload; use `gui` for visualization. See [tutorials](examples/tutorials/README.md), [example guide](docs/EXAMPLES.md), [source inventory](docs/CLASS_METHOD_MATRIX_TR_EN.md), [validation](docs/VALIDATION.md) and [VTK constants](docs/VTK_CONSTANTS.md). The installed SDK is Windows Release and compiler-specific; use compatible ifx module files. Windows GFortran is validated through the Code::Blocks route; Linux and other configurations are not certified. Legacy and parallel formats are outside the validated release scope. VTK indices are zero-based. MIT license applies to original ForVtk contributions; see third-party notices.

## Fortran Binding Standard (FBS-1.0)

ForVtk has been developed with the aim of adhering, as closely as practicable, to the **Fortran Binding Standard (FBS-1.0)**, a proposed specification for consistent and semantically faithful Fortran bindings for C and C++ libraries. It emphasizes native API naming, object-oriented design, interoperability, ownership and lifetime semantics.

Both ForVtk and FBS-1.0 are evolving; full compliance with all provisions of the draft is not claimed.

## Acknowledgments and AI-assisted development

ForVtk was developed with the assistance of ChatGPT (OpenAI), including contributions to architecture, Fortran bindings, C++ interoperability, code generation, debugging, testing and documentation. The project maintainer directs the objectives, design decisions, technical requirements, validation and release management.
