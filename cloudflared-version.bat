@echo off
setlocal enabledelayedexpansion

set LOG=cloudflared_setup.log

:: timestamp
for /f "tokens=2 delims==" %%i in ('wmic os get localdatetime /value') do set dt=%%i
set DATE=%dt:~0,4%-%dt:~4,2%-%dt:~6,2%
set TIME=%dt:~8,2%:%dt:~10,2%

:: lấy version
set VER=
for /f "delims=" %%i in ('cloudflared version 2^>nul') do (
    set VER=%%i
    goto done
)

:done
:: xoá dấu )
if defined VER if "!VER:~-1!"==")" set VER=!VER:~0,-1!

:: xoá dấu ( nếu muốn sạch hơn
set VER=!VER:(=!

if defined VER (
    echo [%DATE% %TIME%] VERSION: !VER! >> %LOG%
) else (
    echo [%DATE% %TIME%] ERROR: cannot get version >> %LOG%
)

exit /b 0