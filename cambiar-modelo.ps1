<#
.SYNOPSIS
  Mete un IFC en el visor y lo publica en la web.

.EXAMPLE
  .\cambiar-modelo.ps1 "C:\Users\Usuario\Desktop\MORADILLA\Moradilla.ifc"
  .\cambiar-modelo.ps1 "C:\ruta\Chalet.ifc" -Nombre "Chalet Norte"
  .\cambiar-modelo.ps1 "C:\ruta\Chalet.ifc" -Anadir      # lo suma a la lista en vez de sustituir
#>
param(
  [Parameter(Mandatory = $true, Position = 0)][string]$Ifc,
  [string]$Nombre,
  [switch]$Anadir,
  [switch]$SinPublicar
)

$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $raiz

if (-not (Test-Path $Ifc)) { throw "No encuentro el archivo: $Ifc" }
if ([IO.Path]::GetExtension($Ifc) -ne '.ifc') { throw "Tiene que ser un .ifc (exporta desde Revit: Archivo > Exportar > IFC)" }

$archivo = [IO.Path]::GetFileName($Ifc)
if (-not $Nombre) { $Nombre = [IO.Path]::GetFileNameWithoutExtension($Ifc) }

New-Item -ItemType Directory -Force -Path "$raiz\modelo" | Out-Null
Copy-Item $Ifc "$raiz\modelo\$archivo" -Force
$mb = [math]::Round((Get-Item "$raiz\modelo\$archivo").Length / 1MB, 2)
Write-Host "Copiado modelo\$archivo ($mb MB)" -ForegroundColor Green

# lista de modelos: el primero es el que se abre por defecto
$json = "$raiz\modelo\modelos.json"
$lista = @()
if ($Anadir -and (Test-Path $json)) {
  $lista = @(Get-Content $json -Raw | ConvertFrom-Json) | Where-Object { $_.archivo -ne $archivo }
}
$nuevo = [pscustomobject]@{ nombre = $Nombre; archivo = $archivo }
$lista = @($nuevo) + $lista
$filas = $lista | ForEach-Object { '  { "nombre": "' + $_.nombre + '", "archivo": "' + $_.archivo + '" }' }
[IO.File]::WriteAllText($json, "[`n" + ($filas -join ",`n") + "`n]`n", (New-Object Text.UTF8Encoding $false))
Write-Host "Lista actualizada: $(($lista | ForEach-Object { $_.nombre }) -join ', ')" -ForegroundColor Green

if ($SinPublicar) { Write-Host "Hecho. No he publicado nada (-SinPublicar)."; exit 0 }

git add modelo
git commit -m "Modelo: $Nombre"
if ($?) {
  git push origin main
  if ($?) { Write-Host "`nPublicado. En 1-2 minutos: https://xubeweb.github.io/visor-bim/" -ForegroundColor Cyan }
} else {
  Write-Host "Nada que publicar: el modelo ya estaba igual." -ForegroundColor Yellow
}
