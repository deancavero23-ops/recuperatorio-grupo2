RECUPERATORIO PRACTICO - PROGRAMACION PARA SEGURIDAD INFORMATICA
Docente: Lic. Carlos Pacheco
Grupo: 2

URL del repositorio online:
https://github.com/deancavero23-ops/recuperatorio-grupo2
Demo online: https://deancavero23-ops.github.io/recuperatorio-grupo2/

Tiempo de trabajo: 10 minutos
Fecha: 06/12/2026

Codigo (PowerShell):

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


Pasos realizados:
1. Se definio el destino 8.8.8.8 (DNS de Google) y la cantidad de 3 intentos.
2. Se uso un ciclo for que se repite 3 veces para simular los intentos de conexion.
3. En cada iteracion se muestra la fecha y hora exacta con Get-Date.
4. Se ejecuta Test-Connection con -Count 1 -Quiet para comprobar si hay respuesta.
5. Dentro del ciclo, un if evalua si el numero de intento es par o impar con el operador %.
6. Al finalizar se imprime el mensaje de que el monitoreo concluyo con exito.

Resultado de la prueba en esta PC:
- Intento 1: 23:58:17 - HAY respuesta - IMPAR
- Intento 2: 23:58:20 - HAY respuesta - PAR
- Intento 3: 23:58:22 - HAY respuesta - IMPAR
- El monitoreo ha concluido con exito.

Como ejecutar el script:
powershell -ExecutionPolicy Bypass -File .\Grupo2-Recuperatorio.ps1

Demo paso a paso:
powershell -ExecutionPolicy Bypass -File .\Grupo2-Demo.ps1
