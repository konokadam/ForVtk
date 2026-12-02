param([switch]$Clean, [ValidateSet('gui','nogui')][string]$Run, [string]$VtkRoot = $(if ($env:VTK_ROOT) { $env:VTK_ROOT } else { 'C:\Program Files (x86)\VTK' }))
if ($env:FORVTK_GNU_ROOT) { $env:Path = "$(Join-Path $env:FORVTK_GNU_ROOT 'bin');$env:Path" }
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$base = Join-Path $root 'build_cb\Release'
$out = Join-Path $base 'tutorials'
$exe = Join-Path $out 'example_unstructured_grid.exe'
if ($Clean) { if (Test-Path $exe) { Remove-Item -LiteralPath $exe -Force }; exit 0 }
$mod = Join-Path $base 'fortran\mod'
$lib = Join-Path $base 'fortran\libforvtk_fortran.a'
$import = Join-Path $base 'bridge\libforvtk.dll.a'
$dll = Join-Path $base 'bridge\forvtk.dll'
$source = Join-Path $root 'examples\tutorials\example_unstructured_grid.f90'
$inputFile = Join-Path $root 'examples\tutorials\data\unstructured_grid.vtu'
foreach ($file in @($mod,$lib,$import,$dll,$source,$inputFile)) {
    if (!(Test-Path -LiteralPath $file)) { throw "Missing prerequisite: $file" }
}
New-Item -ItemType Directory -Force $out | Out-Null
if (!$Run) {
    $tutorialMod = Join-Path $out 'mod'
    New-Item -ItemType Directory -Force $tutorialMod | Out-Null
    & gfortran -cpp -O2 -I $mod -J $tutorialMod $source $lib $import -o $exe
    if ($LASTEXITCODE -ne 0) { throw 'VTU build failed' }
    Copy-Item -LiteralPath $dll -Destination (Join-Path $out 'forvtk.dll') -Force
    Write-Host 'FORVTK_CB_VTU_BUILD_PASS'
} else {
    if (!(Test-Path -LiteralPath $exe)) { throw 'Build the tutorial first' }
    if (!(Test-Path (Join-Path $VtkRoot 'bin'))) { throw 'VTK bin directory missing' }
    $oldPath = $env:Path
    try {
        $env:Path = "$out;$(Join-Path $VtkRoot 'bin');$(Split-Path (Get-Command gfortran.exe).Source);$oldPath"
        & $exe $inputFile (Join-Path $out 'output.vtu') $Run
        if ($LASTEXITCODE -ne 0) { throw "VTU run failed: $LASTEXITCODE" }
    } finally { $env:Path = $oldPath }
}
