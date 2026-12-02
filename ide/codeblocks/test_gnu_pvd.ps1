$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$out = Join-Path $root 'build_cb\pvd_probe'
New-Item -ItemType Directory -Force $out | Out-Null
Push-Location $out
try {
    & gfortran -O2 -J $out -c (Join-Path $root 'src\ForVtkPVDCollection_m.f90') -o pvd.o
    if ($LASTEXITCODE -ne 0) { throw 'PVD compilation failed' }
    if (Test-Path 'libforvtk_pvd_collection.a') { Remove-Item 'libforvtk_pvd_collection.a' }
    & ar rcs libforvtk_pvd_collection.a pvd.o
    if ($LASTEXITCODE -ne 0) { throw 'PVD archive failed' }
    & gfortran -I $out (Join-Path $PSScriptRoot 'test_gnu_pvd.f90') libforvtk_pvd_collection.a -o test_gnu_pvd.exe
    if ($LASTEXITCODE -ne 0) { throw 'PVD link failed' }
    & .\test_gnu_pvd.exe
    if ($LASTEXITCODE -ne 0) { throw 'PVD roundtrip failed' }
} finally { Pop-Location }
