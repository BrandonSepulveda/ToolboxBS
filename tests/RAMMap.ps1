# Prueba el codigo exportado sin lanzar RAMMap ni modificar la memoria.
param([string]$Catalog,[string]$ArchiveModule,[string]$Fixture)
$ErrorActionPreference = 'Stop'
if ($ArchiveModule) { Import-Module $ArchiveModule -Force }
$export = Get-Content -LiteralPath $Catalog -Raw -Encoding UTF8 | ConvertFrom-Json
$task = $export.Tools | Where-Object Id -eq 'clean-ram'
if (!$task.Code -or $task.Code -notmatch 'Start-Process -FilePath \$exe') { throw 'Revisa el punto de prueba de RAMMap' }
$script:called = 0
$script:result = 0
function Get-CimInstance { [pscustomobject]@{TotalVisibleMemorySize=8000000;FreePhysicalMemory=2000000} }
function Start-Process {
    param($FilePath,$ArgumentList,[switch]$Wait,[switch]$PassThru,$ErrorAction)
    if (!(Test-Path -LiteralPath $FilePath) -or $ArgumentList -notin '-Ew','-Et','-Em','-E0' -or !$Wait -or !$PassThru) { throw 'Argumentos incorrectos' }
    $script:called++
    $script:workDir = Split-Path (Split-Path $FilePath)
    Write-Host "Firma y archivo verificados: $(Split-Path $FilePath -Leaf)"
    [pscustomobject]@{ExitCode=$script:result}
}
if ($Fixture) {
    function Invoke-WebRequest { param($Uri,$OutFile,[switch]$UseBasicParsing,$ErrorAction)
        Copy-Item -LiteralPath $Fixture -Destination $OutFile
    }
}
# Las rutas que hereda la tarea cuando la app se abre desde PowerShell 7 (fallo del 28 dic).
$heredadas = "$env:ProgramFiles\PowerShell\7\Modules"
if ($PSVersionTable.PSVersion.Major -le 5) { $env:PSModulePath = "$heredadas;$env:PSModulePath" }
$action = [scriptblock]::Create($export.Preludio + [Environment]::NewLine + $task.Code)
& $action
if ($script:called -ne 4 -or (Test-Path -LiteralPath $script:workDir)) { throw 'Fallo la prueba de extraccion o limpieza' }
if ($Fixture) {
    $script:result = 7
    try { & $action; throw 'Se ignoro el error de RAMMap' } catch { if ($_.Exception.Message -notlike '*codigo 7*') { throw } }
}
function Invoke-WebRequest { param($Uri,$OutFile,[switch]$UseBasicParsing,$ErrorAction)
    Set-Content -LiteralPath $OutFile -Value 'zip corrupto'
}
$before=$script:called
try { & $action; throw 'Se acepto el ZIP corrupto' } catch { $failed = $_.Exception.Message }
if ($script:called -ne $before -or $failed -eq 'Se acepto el ZIP corrupto') { throw 'ZIP corrupto aceptado' }
Write-Host "PASS RAMMap $($PSVersionTable.PSVersion)"
