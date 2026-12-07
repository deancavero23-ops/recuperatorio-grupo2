# Grupo 2 - Recuperatorio Practico
# Modulo: Programacion para Seguridad Informatica
# Docente: Lic. Carlos Pacheco
# Prueba de conectividad de red con Test-Connection

$destino = "8.8.8.8"
$intentos = 3

Write-Host "==============================================" -ForegroundColor Cyan
Write-Host " MONITOREO DE CONECTIVIDAD - DNS DE GOOGLE" -ForegroundColor Cyan
Write-Host " Destino: $destino" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan

for ($i = 1; $i -le $intentos; $i++) {
    Write-Host ""
    Write-Host "Intento $i de $intentos" -ForegroundColor White
    Write-Host ("Fecha y hora: " + (Get-Date -Format "dd/MM/yyyy HH:mm:ss"))

    # Test-Connection reemplaza a ping y -Quiet devuelve True o False
    $hayRespuesta = Test-Connection -ComputerName $destino -Count 1 -Quiet -ErrorAction SilentlyContinue

    if ($hayRespuesta) {
        Write-Host "Estado: HAY respuesta del servidor $destino" -ForegroundColor Green
    } else {
        Write-Host "Estado: NO hay respuesta del servidor $destino" -ForegroundColor Red
    }

    # Estructura condicional: evalua si el numero de intento es par o impar
    if (($i % 2) -eq 0) {
        Write-Host "El intento $i es PAR." -ForegroundColor Cyan
    } else {
        Write-Host "El intento $i es IMPAR." -ForegroundColor Yellow
    }

    if ($i -lt $intentos) {
        Start-Sleep -Seconds 2
    }
}

Write-Host ""
Write-Host "El monitoreo ha concluido con exito." -ForegroundColor Green
Write-Host "Se realizaron $intentos verificaciones a $destino." -ForegroundColor Green
