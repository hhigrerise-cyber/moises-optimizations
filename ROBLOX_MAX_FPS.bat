@echo off
title ROBLOX ULTRA MAX PERFORMANCE
color 0A

:: ===============================
:: PEDIR ADMIN AUTOMATICO
:: ===============================
NET SESSION >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
powershell -Command "Start-Process '%~f0' -Verb RunAs"
exit
)


:MENU
cls
echo ==========================================
echo       ROBLOX ULTRA MAX PERFORMANCE
echo ==========================================
echo.
echo 1 - ACTIVAR MODO COMPETITIVO
echo 2 - RESTAURAR WINDOWS
echo 3 - SALIR
echo.

set /p op=Selecciona:

if %op%==1 goto BOOST
if %op%==2 goto RESTORE
if %op%==3 exit


:BOOST
cls
echo.
echo ACTIVANDO OPTIMIZACION MAXIMA...
echo.


:: PLAN MAXIMO RENDIMIENTO
powercfg -setactive SCHEME_MIN

:: CREAR PLAN ULTIMO RENDIMIENTO SI EXISTE
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul 2>&1


:: CERRAR PROCESOS PESADOS
echo Cerrando procesos...

taskkill /f /im OneDrive.exe >nul 2>&1
taskkill /f /im XboxGameBar.exe >nul 2>&1
taskkill /f /im GameBar.exe >nul 2>&1
taskkill /f /im Widgets.exe >nul 2>&1
taskkill /f /im YourPhone.exe >nul 2>&1
taskkill /f /im SearchHost.exe >nul 2>&1


:: SERVICIOS QUE GASTAN RAM
echo Optimizando servicios...

sc stop SysMain >nul 2>&1
sc stop WSearch >nul 2>&1
sc stop DiagTrack >nul 2>&1
sc stop dmwappushservice >nul 2>&1

sc config SysMain start= disabled
sc config WSearch start= disabled
sc config DiagTrack start= disabled
sc config dmwappushservice start= disabled


:: GAME DVR DESACTIVADO
echo Quitando capturas...

reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f


:: PRIORIDAD GAMING
reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v Win32PrioritySeparation /t REG_DWORD /d 38 /f


:: GPU EN MAXIMO RENDIMIENTO
reg add "HKCU\Software\Microsoft\DirectX\UserGpuPreferences" /v RobloxPlayerBeta.exe /t REG_SZ /d "GpuPreference=2;" /f


:: RED GAMING
netsh int tcp set global autotuninglevel=disabled
netsh int tcp set global rss=enabled


:: LIMPIAR ARCHIVOS TEMP
echo Limpiando...

del /f /s /q %temp%\* >nul 2>&1
del /f /s /q C:\Windows\Temp\* >nul 2>&1

ipconfig /flushdns


:: BORRAR CACHE ROBLOX
rmdir /s /q "%localappdata%\Roblox\logs" >nul 2>&1


echo.
echo ======================================
echo ROBLOX OPTIMIZADO AL MAXIMO
echo ======================================
echo.

start "" "roblox-player:"

pause
goto MENU



:RESTORE
cls
echo RESTAURANDO WINDOWS...


sc config SysMain start= auto
sc start SysMain

sc config WSearch start= delayed-auto
sc start WSearch

sc config DiagTrack start= auto
sc start DiagTrack

sc config dmwappushservice start= auto
sc start dmwappushservice


netsh int tcp set global autotuninglevel=normal


reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 1 /f

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 1 /f


echo.
echo WINDOWS RESTAURADO
echo Reinicia el PC.
pause
goto MENU