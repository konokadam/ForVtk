param([switch]$ConfigureOnly)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
if (-not $env:VTK_ROOT) { $env:VTK_ROOT = 'C:\Program Files (x86)\VTK' }
$vtkBin = (Resolve-Path (Join-Path $env:VTK_ROOT 'bin')).Path
$bin = Join-Path $root 'build_vs\bin\Release'
$env:Path = "$bin;$vtkBin;" + $env:Path
$projects = @{
    'example_unstructured_grid.vfproj' = 'examples/tutorials/data/unstructured_grid.vtu build_vs/output.vtu gui'
    'example_polydata.vfproj' = 'examples/tutorials/data/polydata.vtp build_vs/output.vtp gui'
    'example_rectilinear_grid.vfproj' = 'examples/tutorials/data/rectilinear_grid.vtr build_vs/output.vtr gui'
    'example_structured_grid.vfproj' = 'examples/tutorials/data/structured_grid.vts build_vs/output.vts gui'
    'example_image_data.vfproj' = 'examples/tutorials/data/image_data.vti build_vs/output.vti gui'
    'example_multiblock.vfproj' = 'examples/tutorials/data/multiblock.vtm build_vs/output.vtm gui'
}
foreach ($name in $projects.Keys) {
    $path = Join-Path (Join-Path $PSScriptRoot 'projects') $name
    [xml]$project = Get-Content -LiteralPath $path -Raw
    $userPath = "$path.$env:USERNAME.user"
    if (Test-Path -LiteralPath $userPath) {
        [xml]$user = Get-Content -LiteralPath $userPath -Raw
    } else {
        $user = New-Object System.Xml.XmlDocument
        [void]$user.AppendChild($user.CreateXmlDeclaration('1.0','UTF-8',$null))
        $node = $user.CreateElement('VisualStudioUserFile')
        [void]$user.AppendChild($node)
        foreach ($key in @('ProjectCreator','Keyword','Version','ProjectIdGuid')) {
            $node.SetAttribute($key,$project.DocumentElement.GetAttribute($key))
        }
        [void]$node.AppendChild($user.CreateElement('Configurations'))
    }
    $configs = $user.SelectSingleNode('/VisualStudioUserFile/Configurations')
    if (-not $configs) { throw "Unexpected user file: $userPath" }
    $config = $configs.SelectSingleNode("Configuration[@Name='Release|x64']")
    if (-not $config) {
        $config = $user.CreateElement('Configuration')
        $config.SetAttribute('Name','Release|x64')
        [void]$configs.AppendChild($config)
    }
    $config.SetAttribute('CommandArguments',$projects[$name])
    $config.SetAttribute('WorkingDirectory',$root)
    $config.SetAttribute('Environment',"PATH=$bin;$vtkBin;%PATH%")
    $user.Save($userPath)
    Write-Host "Configured: $userPath"
}
Write-Host 'FORVTK_VS_USER_SETTINGS_CREATED COUNT=6'
if ($ConfigureOnly) { return }
$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$devenv = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -find 'Common7\IDE\devenv.exe' | Select-Object -First 1
if (-not $devenv) { throw 'Visual Studio not found.' }
Start-Process -FilePath $devenv -ArgumentList ('"' + (Join-Path $PSScriptRoot 'ForVtk.sln') + '"')
