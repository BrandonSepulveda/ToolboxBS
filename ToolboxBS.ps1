# Abrir la copia local. El script principal gestiona la elevacion.
$entry = Join-Path $PSScriptRoot 'src\ToolboxBS.ps1'
if (-not (Test-Path -LiteralPath $entry -PathType Leaf)) {
    throw 'Falta src\ToolboxBS.ps1. Extrae el proyecto completo antes de abrirlo.'
}
& $entry @args