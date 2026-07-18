@echo off
title MAX FPS OPTIMIZER
color 0A

echo ===========================================
echo      MAX FPS OPTIMIZER PARA WINDOWS
echo ===========================================

:: Plan de energia
powercfg -setactive SCHEME_MIN

:: Limpiar temporales
del /f /s /q %temp%\* >nul 2>&1
rd /s /q %temp% >nul 2>&1
mkdir %temp%

del /f /s /q C:\Windows\Temp\* >nul 2>&1

:: Vaciar DNS
ipconfig /flushdns

:: Liberar memoria
echo Liberando memoria...

:: Detener servicios pesados
sc stop SysMain
sc config SysMain start=disabled

sc stop DiagTrack
sc config DiagTrack start=disabled

:: Animaciones
reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f

:: Limpiar papelera
PowerShell.exe -Command "Clear-RecycleBin -Force"

:: Verificar archivos del sistema
sfc /scannow

echo.
echo =====================================
echo      OPTIMIZACION FINALIZADA
echo Reinicia el PC.
echo =====================================
pause
