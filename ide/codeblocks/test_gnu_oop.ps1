param([string]$VtkRoot = 'C:\Program Files (x86)\VTK')
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$dll = Join-Path $root 'build_cb\Release\bridge\forvtk.dll'
if (!(Test-Path -LiteralPath $dll)) { throw "Missing DLL: $dll" }
Write-Host "FORVTK_GNU_PROBE_DLL=$dll"
$out = Join-Path $root 'build_cb\oop_probe'
New-Item -ItemType Directory -Force $out | Out-Null
$mod = Join-Path $out 'mod'
$obj = Join-Path $out 'obj'
New-Item -ItemType Directory -Force $mod,$obj | Out-Null
Get-ChildItem -LiteralPath $mod,$obj -File | Where-Object { $_.Extension -in '.mod','.smod','.o' } | Remove-Item -Force
$dumpbin = Get-Command dumpbin.exe -ErrorAction SilentlyContinue
if ($dumpbin) { $dumpbinPath = $dumpbin.Source } else {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
    $dumpbinPath = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find 'VC\Tools\MSVC\**\bin\Hostx64\x64\dumpbin.exe' | Select-Object -First 1
}
if (!$dumpbinPath) { throw 'dumpbin not found' }
$lines = & $dumpbinPath /nologo /exports $dll
if ($LASTEXITCODE -ne 0) { throw 'dumpbin failed' }
$names = @($lines | ForEach-Object { if ($_ -match '^\s*\d+\s+[0-9A-Fa-f]+\s+[0-9A-Fa-f]+\s+(\S+)') { $Matches[1] } })
$required = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'required_exports.txt')
if (!$required -or !$names) { throw 'Missing ABI inventory or DLL exports' }
$missing = @($required | Where-Object { $names -cnotcontains $_ })
if ($missing.Count) { throw "Missing DLL exports: $($missing -join ', ')" }
Write-Host "FORVTK_GNU_PROBE_EXPORTS=$($names.Count)"
$def = Join-Path $out 'forvtk.def'
@('LIBRARY forvtk.dll','EXPORTS') + $names | Set-Content -Encoding ASCII $def
$import = Join-Path $out 'libforvtk.dll.a'
& dlltool -m i386:x86-64 -d $def -l $import
if ($LASTEXITCODE -ne 0) { throw 'dlltool failed' }
$objects = @()
$sources = Get-Content (Join-Path $PSScriptRoot 'gnu_fortran_sources.txt')
Push-Location $out
try {
    foreach ($source in $sources) {
        $object = Join-Path $obj ([IO.Path]::GetFileNameWithoutExtension($source) + '.o')
        Write-Host "Compiling $source"
        & gfortran -cpp -O2 -J $mod -I $mod -c (Join-Path $root "src\$source") -o $object
        if ($LASTEXITCODE -ne 0) { throw "Compilation failed: $source" }
        $objects += $object
    }
    $lib = Join-Path $out 'libforvtk_fortran.a'
    if (Test-Path $lib) { Remove-Item -LiteralPath $lib }
    & ar rcs $lib @objects
    if ($LASTEXITCODE -ne 0) { throw 'ar failed' }
    Write-Host "FORVTK_GNU_MODULE_BUILD_PASS SOURCES=$($objects.Count)"
    $exe = Join-Path $out 'example_offscreen_render.exe'
    & gfortran -I $mod (Join-Path $root 'examples\example_offscreen_render.f90') $lib $import -o $exe
    if ($LASTEXITCODE -ne 0) { throw 'OOP example link failed' }
    Copy-Item -LiteralPath $dll -Destination (Join-Path $out 'forvtk.dll') -Force
    $oldPath = $env:Path
    try {
        $env:Path = "$out;$(Join-Path $VtkRoot 'bin');$(Split-Path (Get-Command gfortran.exe).Source);$oldPath"
        & $exe
        if ($LASTEXITCODE -ne 0) { throw "OOP example failed: $LASTEXITCODE" }
        foreach ($test in @('test_camera_vectors','test_camera_projection','test_camera_directions','test_interactor_key_observer')) {
            $testExe = Join-Path $out "$test.exe"
            & gfortran -I $mod (Join-Path $root "tests\$test.f90") $lib $import -o $testExe
            if ($LASTEXITCODE -ne 0) { throw "GNU test link failed: $test" }
            & $testExe
            if ($LASTEXITCODE -ne 0) { throw "GNU test failed: $test ($LASTEXITCODE)" }
            Write-Host "FORVTK_GNU_TEST_PASS=$test"
        }
        Write-Host 'FORVTK_GNU_CAMERA_CALLBACK_PASS'

    } finally { $env:Path = $oldPath }
    Write-Host 'FORVTK_GNU_OOP_PASS'
} finally { Pop-Location }
