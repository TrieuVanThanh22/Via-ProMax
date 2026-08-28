@echo off
setlocal

cd /d "%~dp0"

echo ========================================
echo          VIA ProMax EXE Builder
echo ========================================
echo.

where pyinstaller >nul 2>nul
if errorlevel 1 (
    echo PyInstaller was not found.
    echo Installing dependencies...
    python -m pip install --upgrade pip
    python -m pip install -r requirements.txt
)

echo.
echo Cleaning previous build...
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist

echo.
echo Building VIA-ProMax.exe...
pyinstaller --clean --noconfirm Via_ProMax.spec

if errorlevel 1 (
    echo.
    echo BUILD FAILED.
    pause
    exit /b 1
)

echo.
echo ========================================
echo BUILD SUCCESSFUL
echo ========================================
echo EXE: %cd%\dist\VIA-ProMax.exe
echo.
pause
