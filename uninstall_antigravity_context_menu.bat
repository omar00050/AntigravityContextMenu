@echo off
:: ============================================================================
:: Antigravity Context Menu Uninstaller
:: ============================================================================
:: This script removes all "Open with Antigravity" context menu entries
:: created by the installer script.
:: 
:: Requires: Administrator privileges
:: ============================================================================

setlocal EnableDelayedExpansion

:: Check for Administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Error: This script requires Administrator privileges.
    echo Please right-click and select "Run as administrator".
    pause
    exit /b 1
)

echo ============================================================================
echo Uninstalling Antigravity Context Menu
echo ============================================================================
echo.

:: Define all supported programming file extensions
set "EXTENSIONS=.js .ts .jsx .tsx .py .php .html .css .json .xml .yml .yaml .java .c .cpp .h .cs .go .rs .sh .bat .ps1 .sql .md .txt .bat"

:: Remove context menu entry for each file extension
echo Removing context menu entries for programming files...
echo.

set "REMOVED=0"

for %%e in (%EXTENSIONS%) do (
    reg query "HKEY_CLASSES_ROOT\SystemFileAssociations\%%e\shell\Antigravity" >nul 2>&1
    if !errorLevel! equ 0 (
        echo Removing entry for %%e files...
        reg delete "HKEY_CLASSES_ROOT\SystemFileAssociations\%%e\shell\Antigravity" /f >nul 2>&1
        set /a REMOVED+=1
    )
)

echo File extension entries removed: %REMOVED%
echo.

:: Remove folder context menu entries
echo Removing folder context menu entries...

reg delete "HKEY_CLASSES_ROOT\Directory\shell\Antigravity" /f >nul 2>&1
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\Antigravity" /f >nul 2>&1

echo.

:: Clean up legacy entries
echo Cleaning up legacy entries...
reg delete "HKEY_CLASSES_ROOT\*\shell\Antigravity" /f >nul 2>&1

:: Restart Windows Explorer
echo.
echo Restarting Windows Explorer...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 1 /nobreak >nul
start explorer.exe
timeout /t 2 /nobreak >nul

echo.
echo ============================================================================
echo Uninstallation Complete!
echo ============================================================================
echo.
echo All Antigravity context menu entries have been removed.
echo Windows Explorer has been restarted.
echo.
pause