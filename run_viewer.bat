@echo off
title EVO WEB 3D CAD & STL VIEWER
cd /d "%~dp0"
echo ========================================================
echo   Menjalankan EVO WEB 3D CAD ^& STL VIEWER...
echo ========================================================
echo.
echo Server lokal sedang berjalan di: http://localhost:8080
echo Membuka browser default secara otomatis...
echo.
echo (Tekan Ctrl+C di jendela ini untuk menghentikan server)
echo ========================================================
echo.

start "" "http://localhost:8080"

where node >nul 2>&1
if %errorlevel% equ 0 (
    node server.js
    goto end
)

if exist "%APPDATA%\Antigravity\bin\agy-node.cmd" (
    call "%APPDATA%\Antigravity\bin\agy-node.cmd" server.js
    goto end
)

where agy-node >nul 2>&1
if %errorlevel% equ 0 (
    call agy-node server.js
    goto end
)

where python >nul 2>&1
if %errorlevel% equ 0 (
    python -m http.server 8080
    goto end
)

echo.
echo ERROR: Node.js atau Python tidak ditemukan.
echo Silakan install Node.js dari https://nodejs.org/
echo.
pause

:end
