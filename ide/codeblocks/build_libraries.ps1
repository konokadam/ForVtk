param([ValidateSet('bridge','fortran','pvd')][string]$Target, [switch]$Clean, [string]$VtkRoot = $(if ($env:VTK_ROOT) { $env:VTK_ROOT } else { 'C:\Program Files (x86)\VTK' }))
if ($env:FORVTK_GNU_ROOT) { $env:Path = "$(Join-Path $env:FORVTK_GNU_ROOT 'bin');$env:Path" }
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$out = Join-Path $root 'build_cb\Release'
$work = Join-Path $out $Target
if ($Clean) { if (Test-Path $work) { Remove-Item -LiteralPath $work -Recurse -Force }; exit 0 }
New-Item -ItemType Directory -Force $work | Out-Null
$out = $work
if ($Target -eq 'bridge') {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
    $msbuild = & $vswhere -latest -products '*' -requires Microsoft.Component.MSBuild -find 'MSBuild\**\Bin\MSBuild.exe' | Select-Object -First 1
    if (!$msbuild) { throw 'MSBuild not found' }
    $project = Join-Path $root 'ide\visual_studio\projects\forvtk.vcxproj'
    & $msbuild $project /t:Build /p:Configuration=Release /p:Platform=x64 "/p:VTK_ROOT=$VtkRoot" "/p:OutDir=$out\" "/p:IntDir=$out\obj\"
    if ($LASTEXITCODE -ne 0) { throw 'MSBuild failed' }
    $dll = Join-Path $out 'forvtk.dll'
    if (!(Test-Path $dll)) { throw 'Bridge DLL missing' }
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
$def = Join-Path $out 'forvtk.def'
@('LIBRARY forvtk.dll','EXPORTS') + $names | Set-Content -Encoding ASCII $def
$import = Join-Path $out 'libforvtk.dll.a'
& dlltool -m i386:x86-64 -d $def -l $import
if ($LASTEXITCODE -ne 0) { throw 'dlltool failed' }
    Write-Host 'FORVTK_CB_BRIDGE_PASS'
} elseif ($Target -eq 'fortran') {
$mod = Join-Path $out 'mod'
$obj = Join-Path $out 'obj'
New-Item -ItemType Directory -Force $mod,$obj | Out-Null
Get-ChildItem -LiteralPath $mod,$obj -File | Where-Object { $_.Extension -in '.mod','.smod','.o' } | Remove-Item -Force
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
} finally { Pop-Location }
} else {
    $precisionMod = Join-Path $root 'build_cb\Release\fortran\mod'
    if (!(Test-Path (Join-Path $precisionMod 'vtk_precision_m.mod'))) {
        & $PSCommandPath -Target fortran
        if ($LASTEXITCODE -ne 0) { throw 'Fortran dependency build failed' }
    }
    & gfortran -O2 -I $precisionMod -J $out -c (Join-Path $root 'src\ForVtkPVDCollection_m.f90') -o (Join-Path $out 'pvd.o')
    if ($LASTEXITCODE -ne 0) { throw 'PVD compile failed' }
    & gfortran -O2 -I $precisionMod -I $out -J $out -c (Join-Path $root 'src\ForVtkPVDSeriesViewer_m.f90') -o (Join-Path $out 'viewer.o')
    if ($LASTEXITCODE -ne 0) { throw 'PVD viewer compile failed' }
    & ar rcs (Join-Path $out 'libforvtk_pvd_collection.a') (Join-Path $out 'pvd.o') (Join-Path $out 'viewer.o')
    if ($LASTEXITCODE -ne 0) { throw 'PVD archive failed' }
    Write-Host 'FORVTK_CB_PVD_PASS'
}
