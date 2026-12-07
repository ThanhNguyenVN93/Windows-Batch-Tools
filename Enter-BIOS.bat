@echo off
title Auto Check & Enter BIOS / UEFI

:: 1. Check Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Vui long chuot phai chon "Run as administrator"!
    echo [!] Please right-click and select "Run as administrator"!
    pause
    exit /b 1
)

:: 2. Detect Windows version (6.1 = Win 7, 6.2/6.3 = Win 8/8.1, 10.0 = Win 10/11)
for /f "tokens=4-5 delims=. " %%a in ('ver') do (
    set "WIN_MAJOR=%%a"
    set "WIN_MINOR=%%b"
)

set "IS_WIN7=0"
if "%WIN_MAJOR%"=="6" if "%WIN_MINOR%"=="1" set "IS_WIN7=1"

:: 3. Detect Boot Mode: UEFI (GPT) vs Legacy BIOS (MBR) via bcdedit
set "BOOT_MODE=Legacy (MBR)"
bcdedit | findstr /i "winload.efi" >nul 2>&1
if %errorlevel% equ 0 set "BOOT_MODE=UEFI (GPT)"

:: Display detected system info
echo ==========================================
echo  Windows Version : %WIN_MAJOR%.%WIN_MINOR%
echo  Boot Mode       : %BOOT_MODE%
echo ==========================================
echo.

:: 4. Decision logic
if "%IS_WIN7%"=="1" (
    echo [!] Phat hien Windows 7.
    echo     Windows 7 khong ho tro lenh vao thang BIOS tu he dieu hanh.
    goto :MANUAL_BIOS
)

if "%BOOT_MODE%"=="Legacy (MBR)" (
    echo [!] Phat hien may dang chay Legacy BIOS ^(MBR^).
    echo     Chi chuan UEFI ^(GPT^) moi ho tro vao thang BIOS tu Windows.
    goto :MANUAL_BIOS
)

:: Windows 8/10/11 + UEFI (GPT)
echo [OK] May ho tro vao thang UEFI/BIOS. Dang khoi dong lai...
shutdown /r /fw /t 0
exit /b 0

:MANUAL_BIOS
echo.
set /p "CHOICE=Ban co muon khoi dong lai ngay de bam phim vao BIOS (Del/F2/F10/F12) khong? (Y/N): "
if /i "%CHOICE%"=="Y" shutdown /r /t 0
pause
