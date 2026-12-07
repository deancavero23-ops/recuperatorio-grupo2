<#
  DEMO PASO A PASO - GRUPO 2
  Recuperatorio Practico - Programacion para Seguridad Informatica

  Hace lo mismo que Grupo2-Recuperatorio.ps1, pero explica cada paso
  y espera Enter entre intento e intento.

  Uso normal (interactivo):
      powershell -ExecutionPolicy Bypass -File .\Grupo2-Demo.ps1

  Uso automatico (sin esperar Enter):
      powershell -ExecutionPolicy Bypass -File .\Grupo2-Demo.ps1 -Auto
#>

param(
    [switch]$Auto
)

function Titulo($numero, $texto) {
    Write-Host ""
    Write-Host ("=" * 62) -ForegroundColor DarkCyan
    Write-Host "  PASO $numero : $texto" -ForegroundColor Cyan
    Write-Host ("=" * 62) -ForegroundColor DarkCyan
}

function Pausa($mensaje = "Presione Enter para continuar") {
    if ($Auto) {
        Start-Sleep -Milliseconds 1200
    } else {
        Read-Host $mensaje | Out-Null
    }
}

Clear-Host
Write-Host ""
Write-Host "  DEMO - GRUPO 2 - RECUPERATORIO PRACTICO" -ForegroundColor Yellow
Write-Host "  Prueba de conectividad de red" -ForegroundColor DarkGray
Write-Host ""

# ------------------------------------------------------------------
Titulo 1 "Definir el destino y la cantidad de intentos"
Write-Host "  Destino: 8.8.8.8 (DNS de Google)" -ForegroundColor White
Write-Host "  Intentos: 3" -ForegroundColor White
$destino = "8.8.8.8"
$intentos = 3
Pausa

# ------------------------------------------------------------------
Titulo 2 "Ciclo repetitivo de 3 intentos"
Write-Host "  for (`$i = 1; `$i -le 3; `$i++)" -ForegroundColor Green
Write-Host ""

for ($i = 1; $i -le $intentos; $i++) {
    Write-Host "  --- Intento $i de $intentos ---" -ForegroundColor White
    Write-Host ("  Fecha y hora: " + (Get-Date -Format "dd/MM/yyyy HH:mm:ss"))

    # Test-Connection reemplaza a ping
    $hayRespuesta = Test-Connection -ComputerName $destino -Count 1 -Quiet -ErrorAction SilentlyContinue

    if ($hayRespuesta) {
        Write-Host "  Resultado: HAY respuesta del servidor $destino" -ForegroundColor Green
    } else {
        Write-Host "  Resultado: NO hay respuesta del servidor $destino" -ForegroundColor Red
    }

    # Condicional: intento par o impar
    if (($i % 2) -eq 0) {
        Write-Host "  El intento $i es PAR." -ForegroundColor Cyan
    } else {
        Write-Host "  El intento $i es IMPAR." -ForegroundColor Yellow
    }

    if ($i -lt $intentos) {
        Pausa "Presione Enter para el siguiente intento"
    }
}

# ------------------------------------------------------------------
Titulo 3 "Mensaje final del monitoreo"
Write-Host "  El monitoreo ha concluido con exito." -ForegroundColor Green
Write-Host "  Se realizaron $intentos verificaciones a $destino." -ForegroundColor Green
Write-Host ""
Write-Host "  FIN DE LA DEMO" -ForegroundColor Yellow
Write-Host ""
