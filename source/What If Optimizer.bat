@echo off
title WHAT IF MASTER OPTIMIZER
color 0A
mode 100,35

:: ============================
:: ADMIN CHECK
:: ============================
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Please run as Administrator
    pause
    exit
)

set "BASE=%~dp0"
set "LOG=%BASE%optimizer_log.txt"
echo ==== WHAT IF MASTER LOG ==== > "%LOG%"

goto boot

:: ============================
:: FAST LOADING BAR
:: ============================
:bar
setlocal EnableDelayedExpansion
set "bar="
for /l %%A in (1,1,15) do (
    set "bar=!bar!#"
    cls
    echo.
    echo  ==================================================
    echo        WHAT IF MASTER OPTIMIZER LOADING
    echo  ==================================================
    echo.
    echo        Loading: [!bar!]
    echo.
    timeout /t 0 >nul
)
endlocal
exit /b

:: ============================
:: BOOT SCREEN
:: ============================
:boot
cls
echo.
echo  ==================================================
echo        WHAT IF MASTER OPTIMIZER STARTING
echo  ==================================================
echo.

call :bar

cls
echo.
echo  ==================================================
echo                SYSTEM READY
echo  ==================================================
timeout /t 1 >nul
goto menu

:: ============================
:: MAIN MENU
:: ============================
:menu
cls
echo  ==================================================
echo            WHAT IF MASTER OPTIMIZER
echo  ==================================================
echo.
echo   STATUS: ONLINE
echo   ENGINE: ACTIVE
echo   LOG: ENABLED
echo  --------------------------------------------------
echo.
echo   [0] CREATE SYSTEM RESTORE POINT
echo   [1] BOOSTER MODULE (REGEDITS)
echo   [2] OPTIMIZER MODULE (DEEP CLEAN + BASIC SYSTEM TWEAKS)
echo   [3] GAMING MODE (APPLY ALL OPTIMIZATION TWEAKS AT ONCE)
echo   [4] RESTORE CENTER (RESTART AFTER RESTORING TO SEE CHANGES)
echo   [5] VIEW LOGS
echo   [6] EXIT
echo.
echo  --------------------------------------------------
echo.
set /p m=Please input your selection: 

if "%m%"=="0" goto restorepoint
if "%m%"=="1" goto booster
if "%m%"=="2" goto optimizer
if "%m%"=="3" goto gaming
if "%m%"=="4" goto restore
if "%m%"=="5" goto logs
if "%m%"=="6" exit

goto menu

:: ============================
:: BOOSTER MODULE (REGEDITS)
:: ============================
:booster
cls
echo  ==================================================
echo              BOOSTER MODULE (REGEDITS)
echo  ==================================================
echo.
echo   [1] CPU PRIORITY
echo   [2] RAM OPTIMIZATION
echo   [3] VALORANT PRIORITY
echo   [4] SYSTEM TWEAKS
echo   [5] BACK
echo.
echo  --------------------------------------------------
set /p b=Please input your selection: 

if "%b%"=="1" goto cpu
if "%b%"=="2" goto ram
if "%b%"=="3" goto valo
if "%b%"=="4" goto tweaks
if "%b%"=="5" goto menu

goto booster

:: ============================
:: CPU PRIORITY
:: ============================
:cpu
cls
echo CPU PRIORITY ENGINE
echo 1. Intel
echo 2. AMD
echo.
set /p c=Please input your selection: 

call :bar

if "%c%"=="1" reg import "cpu_priority\intel\intel_cpu.reg"
if "%c%"=="2" reg import "cpu_priority\amd\amd_cpu.reg"

echo CPU Priority Applied >> "%LOG%"
pause
goto booster

:: ============================
:: RAM OPTIMIZATION
:: ============================
:ram
cls
echo RAM OPTIMIZATION ENGINE
echo Enter RAM size (2-128):
echo.
set /p r=Please input your selection: 

call :bar

if exist "ram_optimization\%r%gb.reg" (
    reg import "ram_optimization\%r%gb.reg"
    echo RAM Optimization Applied >> "%LOG%"
) else (
    echo Invalid RAM Profile
)

pause
goto booster

:: ============================
:: VALORANT PRIORITY
:: ============================
:valo
cls
echo VALORANT PRIORITY MODE
echo 1. Normal
echo 2. Above Normal
echo 3. High
echo.
set /p v=Please input your selection: 

call :bar

if "%v%"=="1" reg import "valorant_priority\normal.reg"
if "%v%"=="2" reg import "valorant_priority\above_normal.reg"
if "%v%"=="3" reg import "valorant_priority\high.reg"

echo Valorant Priority Applied >> "%LOG%"
pause
goto booster

:: ============================
:: SYSTEM TWEAKS
:: ============================
:tweaks
call :bar

for %%f in (system_tweaks\*.reg) do (
    reg import "%%f"
)

echo System Tweaks Applied >> "%LOG%"
pause
goto booster

:: =====================================================
::  OPTIMIZER MODULE (DEEP CLEAN + BASIC SYSTEM TWEAKS)
:: =====================================================
:optimizer
cls
echo  ==================================================
echo  OPTIMIZER MODULE (DEEP CLEAN + BASIC SYSTEM TWEAKS)
echo  ==================================================
echo.
echo   [1] QUICK CLEAN
echo   [2] DEEP CLEAN
echo   [3] NETWORK FIX
echo   [4] GPU BOOST
echo   [5] STARTUP MANAGER
echo   [6] SYSTEM INFO
echo   [7] BACK
echo.
echo  --------------------------------------------------
set /p o=Please input your selection: 

if "%o%"=="1" goto quick
if "%o%"=="2" goto deep
if "%o%"=="3" goto net
if "%o%"=="4" goto gpu
if "%o%"=="5" goto startup
if "%o%"=="6" goto info
if "%o%"=="7" goto menu

goto optimizer

:: ============================
:: QUICK CLEAN
:: ============================
:quick
call :bar
del /s /f /q "%temp%\*" >nul 2>&1
echo Quick Clean Done >> "%LOG%"
pause
goto optimizer

:: ============================
:: DEEP CLEAN
:: ============================
:deep
call :bar

del /s /f /q "%temp%\*" >nul 2>&1
del /s /f /q "C:\Windows\Temp\*" >nul 2>&1
del /s /f /q "C:\Windows\Prefetch\*" >nul 2>&1

net stop wuauserv >nul 2>&1
del /s /f /q "C:\Windows\SoftwareDistribution\Download\*" >nul 2>&1
net start wuauserv >nul 2>&1

powershell -Command "Clear-RecycleBin -Force" >nul 2>&1

echo Deep Clean Done >> "%LOG%"
pause
goto optimizer

:: ============================
:: NETWORK FIX
:: ============================
:net
call :bar
ipconfig /flushdns >nul
netsh winsock reset >nul
netsh int ip reset >nul
echo Network Fixed >> "%LOG%"
pause
goto optimizer

:: ============================
:: GPU BOOST
:: ============================
:gpu
call :bar
reg add "HKCU\Software\Microsoft\DirectX\UserGpuPreferences" /v "GpuPreference" /t REG_SZ /d "2" /f >nul
echo GPU Boost Applied >> "%LOG%"
pause
goto optimizer

:: ============================
:: STARTUP MANAGER
:: ============================
:startup
start taskmgr
goto optimizer

:: ============================
:: SYSTEM INFO
:: ============================
:info
systeminfo
pause
goto optimizer

:: ============================
:: GAMING MODE
:: ============================
:gaming
cls
echo.
echo  ==================================================
echo              GAMING MODE ACTIVATED
echo  ==================================================
echo.

call :bar

for %%f in (system_tweaks\*.reg) do reg import "%%f"

ipconfig /flushdns >nul
del /s /f /q "%temp%\*" >nul 2>&1

echo Gaming Mode Applied >> "%LOG%"
pause
goto menu

:: ============================
:: RESTORE CENTER
:: ============================
:restore
cls
echo Restoring System...

call :bar

for %%f in (restore\*.reg) do reg import "%%f"

reg import "restore\reset_to_default_ram.reg"

echo System Restored >> "%LOG%"
pause
goto menu

:: ============================
:: LOGS
:: ============================
:logs
cls
type "%LOG%"
pause
goto menu

:restorepoint
cls
echo Creating System Restore Point...
echo Please wait...

call :bar

powershell -ExecutionPolicy Bypass -Command ^
"Checkpoint-Computer -Description 'WHAT IF OPTIMIZER RESTORE POINT' -RestorePointType 'MODIFY_SETTINGS'"

if %errorlevel%==0 (
    echo Restore Point Created Successfully >> "%LOG%"
    echo System Restore Point Created Successfully
) else (
    echo Failed to Create Restore Point >> "%LOG%"
    echo Failed to Create Restore Point
)

pause
goto menu