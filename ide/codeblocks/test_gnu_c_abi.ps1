param([string]$VtkRoot = 'C:\Program Files (x86)\VTK')
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$dll = Join-Path $root 'build_vs\bin\Release\forvtk.dll'
if (!(Test-Path $dll)) { throw "Missing DLL: $dll" }
$out = Join-Path $root 'build_cb\abi_probe'
New-Item -ItemType Directory -Force $out | Out-Null
$def = Join-Path $out 'forvtk.def'
@('LIBRARY forvtk.dll','EXPORTS','fv_points_new','fv_points_insert','fv_points_get','fv_points_count','fv_delete') | Set-Content -Encoding ASCII $def
$lib = Join-Path $out 'libforvtk.dll.a'
$exe = Join-Path $out 'test_gnu_c_abi.exe'
& dlltool -m i386:x86-64 -d $def -l $lib
if ($LASTEXITCODE -ne 0) { throw 'dlltool failed' }
& gfortran -std=f2008 -Wall -Wextra -fcheck=all (Join-Path $PSScriptRoot 'test_gnu_c_abi.f90') $lib -o $exe
if ($LASTEXITCODE -ne 0) { throw 'gfortran failed' }
Copy-Item -LiteralPath $dll -Destination (Join-Path $out 'forvtk.dll') -Force
$oldPath = $env:Path
try {
    $env:Path = "$out;$(Join-Path $VtkRoot 'bin');$(Split-Path (Get-Command gfortran.exe).Source);$oldPath"
    & $exe
    if ($LASTEXITCODE -ne 0) { throw "ABI probe failed: $LASTEXITCODE" }
} finally { $env:Path = $oldPath }
