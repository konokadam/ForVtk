param(
    [string]$CodeBlocksRoot = 'C:\CodeBlocks',
    [string]$VtkRoot = 'C:\Program Files (x86)\VTK',
    [string]$GnuRoot = 'C:\gcc'
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$workspace = Join-Path $PSScriptRoot 'ForVtk.workspace'
$exe = Join-Path $CodeBlocksRoot 'codeblocks.exe'
if (!(Test-Path -LiteralPath $exe -PathType Leaf)) {
    $cmd = Get-Command codeblocks.exe -ErrorAction SilentlyContinue
    if (!$cmd) { throw 'Code::Blocks not found. Specify -CodeBlocksRoot.' }
    $exe = $cmd.Source
}
$vtkBin = Join-Path $VtkRoot 'bin'
$gnuBin = Join-Path $GnuRoot 'bin'
$bridge = Join-Path $root 'build_cb\Release\bridge'
foreach ($file in @($workspace, (Join-Path $gnuBin 'gfortran.exe'), $vtkBin)) {
    if (!(Test-Path -LiteralPath $file)) { throw "Missing prerequisite: $file" }
}
if (Get-Process codeblocks -ErrorAction SilentlyContinue) {
    throw 'Close all Code::Blocks instances before launching this workspace.'
}
$oldPath = $env:Path
$oldVtkRoot = $env:VTK_ROOT
$oldGnuRoot = $env:FORVTK_GNU_ROOT
try {
    $env:Path = "$bridge;$vtkBin;$gnuBin;$oldPath"
    $env:VTK_ROOT = $VtkRoot
    $env:FORVTK_GNU_ROOT = $GnuRoot
    Start-Process -FilePath $exe -ArgumentList ('"' + $workspace + '"') -WorkingDirectory $root
    Write-Host 'FORVTK_CB_LAUNCH_REQUESTED'
} finally {
    $env:Path = $oldPath
    $env:VTK_ROOT = $oldVtkRoot
    $env:FORVTK_GNU_ROOT = $oldGnuRoot
}
