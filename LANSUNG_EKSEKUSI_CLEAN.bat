@echo off
setlocal EnableDelayedExpansion
title Pembersih Sistem & DNS Otomatis
mode con: cols=65 lines=16
color 0B

:: Cek hak akses Administrator
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0C
    echo.
    echo  [!] AKSES DITOLAK!
    echo  Silakan Klik Kanan pada file ini lalu pilih:
    echo  "Run as administrator"
    echo.
    pause
    exit
)

:: Tahap 0 - Inisialisasi
call :DrawBar 0 "Mempersiapkan sistem pembersihan..."
timeout /t 1 >nul

:: Tahap 1 - User Temp
call :DrawBar 15 "Membersihkan folder User Temp (%%temp%%)..."
del /s /f /q "%temp%\*.*" >nul 2>&1
for /d %%p in ("%temp%\*.*") do rmdir "%%p" /s /q >nul 2>&1
timeout /t 1 >nul

:: Tahap 2 - Windows Temp
call :DrawBar 30 "Membersihkan folder Windows Temp..."
del /s /f /q "C:\Windows\Temp\*.*" >nul 2>&1
for /d %%p in ("C:\Windows\Temp\*.*") do rmdir "%%p" /s /q >nul 2>&1
timeout /t 1 >nul

:: Tahap 3 - Prefetch
call :DrawBar 45 "Membersihkan folder Prefetch..."
del /s /f /q "C:\Windows\Prefetch\*.*" >nul 2>&1
for /d %%p in ("C:\Windows\Prefetch\*.*") do rmdir "%%p" /s /q >nul 2>&1
timeout /t 1 >nul

:: Tahap 4 - Pembersih DNS & Refresh Jaringan
call :DrawBar 60 "Membersihkan Cache DNS & Refresh Jaringan..."
ipconfig /flushdns >nul 2>&1
ipconfig /registerdns >nul 2>&1
netsh winsock reset >nul 2>&1
timeout /t 1 >nul

:: Tahap 5 - Recycle Bin
call :DrawBar 75 "Mengosongkan Recycle Bin..."
rd /s /q %systemdrive%\$Recycle.Bin >nul 2>&1
timeout /t 1 >nul

:: Tahap 6 - Disk Cleanup
call :DrawBar 90 "Menjalankan Disk Cleanup (cleanmgr)..."
cleanmgr /verylowdisk

:: Tahap 7 - Selesai
color 0A
call :DrawBar 100 "PEMBERSIHAN SELESAI! Menutup dalam 4 detik..."
timeout /t 4 >nul
exit

:: ==========================================================
:: FUNGSI RENDER PROGRESS BAR-HAMDAN SIREGAR
:: ==========================================================
:DrawBar
cls
set "pct=%~1"
set "msg=%~2"
set /a "filled=pct / 2"
set "bar="

for /L %%i in (1,1,50) do (
    if %%i leq !filled! (
        set "bar=!bar!#"
    ) else (
        set "bar=!bar!-"
    )
)

echo.
echo  ============================================================
echo            PEMBERSIH FILE SAMPAH & DNS OTOMATIS
echo  ============================================================
echo.
echo   Status : !msg!
echo.
echo   [!bar!] !pct!%%
echo.
echo  ============================================================
goto :eof
