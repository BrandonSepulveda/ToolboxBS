$ErrorActionPreference = 'Stop'
Push-Location (Join-Path $PSScriptRoot '..')
try {
    $compiler = Join-Path $env:windir 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
    if (!(Test-Path $compiler)) { $compiler = $compiler.Replace('Framework64','Framework') }
    New-Item -ItemType Directory -Force dist\src | Out-Null
    Copy-Item src\ToolboxBS.ps1 dist\src\
    Copy-Item LICENSE dist\
    & $compiler /nologo /target:winexe /out:dist\ToolboxBS.exe packaging\Windows.cs
    if ($LASTEXITCODE) { throw 'Error compilando ToolboxBS' }
    & $compiler /nologo /target:winexe /define:SETUP /resource:dist\ToolboxBS.exe,App /resource:src\ToolboxBS.ps1,Source /resource:LICENSE,License /out:dist\ToolboxBS-Setup.exe packaging\Windows.cs
    if ($LASTEXITCODE) { throw 'Error compilando el instalador' }
    Get-FileHash dist\*.exe
} finally { Pop-Location }
