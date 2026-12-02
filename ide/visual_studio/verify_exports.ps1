param([string]$Reference = "build/bin/Release/forvtk.dll", [string]$Candidate = "build_vs/bin/Release/forvtk.dll")
$ErrorActionPreference = 'Stop'
$dumpbin = Get-Command dumpbin.exe -ErrorAction SilentlyContinue
if ($dumpbin) { $dumpbinPath = $dumpbin.Source } else {
    $vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
    if (!(Test-Path -LiteralPath $vswhere)) { throw 'Use Visual Studio Developer PowerShell: vswhere not found.' }
    $dumpbinPath = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find 'VC\Tools\MSVC\**\bin\Hostx64\x64\dumpbin.exe' | Select-Object -First 1
    if (!$dumpbinPath -or !(Test-Path -LiteralPath $dumpbinPath)) { throw 'dumpbin not found; use Visual Studio Developer PowerShell.' }
}
function Get-Exports($Path) {
    if (!(Test-Path -LiteralPath $Path -PathType Leaf)) { throw "Missing DLL: $Path" }
    $lines = & $dumpbinPath /nologo /exports $Path
    if ($LASTEXITCODE -ne 0) { throw "dumpbin failed: $Path" }
    $names = @($lines | ForEach-Object { if ($_ -match '^\s*\d+\s+[0-9A-Fa-f]+\s+[0-9A-Fa-f]+\s+(\S+)') { $Matches[1] } })
    if ($names.Count -eq 0) { throw "No exports parsed: $Path" }
    return $names
}
$a = @(Get-Exports $Reference)
$b = @(Get-Exports $Candidate)
$delta = @(Compare-Object -ReferenceObject $a -DifferenceObject $b -CaseSensitive)
Write-Host "REFERENCE_EXPORTS=$($a.Count) CANDIDATE_EXPORTS=$($b.Count)"
if ($delta.Count -ne 0 -or $a.Count -ne $b.Count) { $delta | Format-Table -AutoSize; Write-Host 'FORVTK_VS_EXPORTS_FAIL'; exit 1 }
Write-Host 'FORVTK_VS_EXPORTS_PASS'
