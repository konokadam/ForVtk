if ($env:FORVTK_GNU_ROOT) { $env:Path = "$(Join-Path $env:FORVTK_GNU_ROOT 'bin');$env:Path" }
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$out = Join-Path $root 'build_cb\pvd_probe'
New-Item -ItemType Directory -Force $out | Out-Null
$precisionMod = Join-Path $root 'build_cb\Release\fortran\mod'
if (!(Test-Path (Join-Path $precisionMod 'vtk_precision_m.mod'))) {
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'build_libraries.ps1') -Target fortran
    if ($LASTEXITCODE -ne 0) { throw 'Fortran dependency build failed' }
}
Push-Location $out
try {
    & gfortran -O2 -I $precisionMod -J $out -c (Join-Path $root 'src\ForVtkPVDCollection_m.f90') -o pvd.o
    if ($LASTEXITCODE -ne 0) { throw 'PVD compilation failed' }
    if (Test-Path 'libforvtk_pvd_collection.a') { Remove-Item 'libforvtk_pvd_collection.a' }
    & ar rcs libforvtk_pvd_collection.a pvd.o
    if ($LASTEXITCODE -ne 0) { throw 'PVD archive failed' }
    & gfortran -I $precisionMod -I $out (Join-Path $PSScriptRoot 'test_gnu_pvd.f90') libforvtk_pvd_collection.a -o test_gnu_pvd.exe
    if ($LASTEXITCODE -ne 0) { throw 'PVD link failed' }
    & .\test_gnu_pvd.exe
    if ($LASTEXITCODE -ne 0) { throw 'PVD roundtrip failed' }
} finally { Pop-Location }
