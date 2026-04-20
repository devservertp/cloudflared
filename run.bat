@echo off
setlocal

set LOG=cloudflared_setup.log
set TOOL=cloudflared
set INSTALL_DIR=C:\Program Files\cloudflared
set TMP=%temp%\cf_ver.txt

:: =============================
:: TIME (FIX chuẩn)
:: =============================
for /f "tokens=2 delims==" %%i in ('wmic os get localdatetime /value') do set dt=%%i
set DATE=%dt:~0,4%-%dt:~4,2%-%dt:~6,2%
set TIME=%dt:~8,2%:%dt:~10,2%

:: =============================
:: KILL PROCESS
:: =============================
taskkill /f /im cloudflared.exe >nul 2>&1
if not errorlevel 1 (
    echo [%DATE% %TIME%] killed cloudflared >> %LOG%
)

:: =============================
:: CHECK PATH
:: =============================
where %TOOL% >nul 2>&1
if errorlevel 1 (
    echo [%DATE% %TIME%] not in PATH >> %LOG%

    if exist "%INSTALL_DIR%" (
        setx PATH "%PATH%;%INSTALL_DIR%" >nul 2>&1
        echo [%DATE% %TIME%] PATH updated >> %LOG%
    ) else (
        echo [%DATE% %TIME%] INSTALL DIR NOT FOUND >> %LOG%
        exit /b 1
    )
) else (
    echo [%DATE% %TIME%] already in PATH >> %LOG%
)

:: =============================
:: VERSION (FIXED 100%)
:: =============================
cloudflared-version.bat  "%TMP%" 2>&1

set VER=
for /f "delims=" %%i in (%TMP%) do set VER=%%i

del "%TMP%" >nul 2>&1

if defined VER (
    echo [%DATE% %TIME%] VERSION: %VER% >> %LOG%
) else (
    echo [%DATE% %TIME%] ERROR: cannot get version >> %LOG%
)

exit /b 0