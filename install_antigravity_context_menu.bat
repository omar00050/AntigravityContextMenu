@echo off
:: ============================================================================
:: Antigravity Context Menu Installer
:: ============================================================================
:: This script adds "Open with Antigravity" to the context menu for 
:: programming/code files AND folders.
:: 
:: Windows 11: Choose to show in both menus (Y) or extended only (N)
:: Windows 10: Always shows in main menu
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

:: Set the Antigravity executable path
set "EXE_PATH=%LOCALAPPDATA%\Programs\Antigravity\Antigravity.exe"

:: Verify the executable exists
if not exist "%EXE_PATH%" (
    echo Error: Antigravity.exe not found at:
    echo %EXE_PATH%
    echo.
    echo Please verify the installation path.
    pause
    exit /b 1
)

echo ============================================================================
echo Installing Antigravity Context Menu for Code Files and Folders
echo ============================================================================
echo.

:: Define all supported programming file extensions
set "EXTENSIONS=.js .ts .jsx .tsx .py .php .html .css .json .xml .yml .yaml .java .c .cpp .h .cs .go .rs .sh .bat .ps1 .sql .md .txt .bat"


:: Add context menu entry for each file extension
echo Adding context menu entries for programming files...
echo.

for %%e in (%EXTENSIONS%) do (
    echo Processing %%e files...
    
    :: Create the shell entry
    reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\%%e\shell\Antigravity" /ve /t REG_SZ /d "Open with Antigravity" /f >nul 2>&1
    
    :: Add the icon
    reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\%%e\shell\Antigravity" /v "Icon" /t REG_SZ /d "%EXE_PATH%" /f >nul 2>&1
    
    :: Add the command
    reg add "HKEY_CLASSES_ROOT\SystemFileAssociations\%%e\shell\Antigravity\command" /ve /t REG_SZ /d "\"%EXE_PATH%\" \"%%1\"" /f >nul 2>&1
)

:: Add context menu entry for folders (right-clicking a folder icon)
echo.
echo Adding context menu entry for folders...
echo.

reg add "HKEY_CLASSES_ROOT\Directory\shell\Antigravity" /ve /t REG_SZ /d "Open with Antigravity" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\shell\Antigravity" /v "Icon" /t REG_SZ /d "%EXE_PATH%" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\shell\Antigravity\command" /ve /t REG_SZ /d "\"%EXE_PATH%\" \"%%1\"" /f >nul 2>&1

:: Add context menu entry for folder background (right-clicking empty space)
echo Adding context menu entry for folder background...
echo.

reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Antigravity" /ve /t REG_SZ /d "Open with Antigravity" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Antigravity" /v "Icon" /t REG_SZ /d "%EXE_PATH%" /f >nul 2>&1
reg add "HKEY_CLASSES_ROOT\Directory\Background\shell\Antigravity\command" /ve /t REG_SZ /d "\"%EXE_PATH%\" \"%%V\"" /f >nul 2>&1

:: Remove Extended flag to show in both main menu and "Show more options"
reg delete "HKEY_CLASSES_ROOT\Directory\Background\shell\Antigravity" /v "Extended" /f >nul 2>&1

:: Clean up any legacy global file entries
echo.
echo Cleaning up legacy entries (if any)...
reg delete "HKEY_CLASSES_ROOT\*\shell\Antigravity" /f >nul 2>&1

:: Restart Windows Explorer to apply changes immediately
echo.
echo Restarting Windows Explorer to apply changes...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 1 /nobreak >nul
start explorer.exe
timeout /t 3 /nobreak >nul

echo.
echo ============================================================================
echo Installation Complete!
echo ============================================================================
echo.
echo The "Open with Antigravity" context menu entry has been added to:
echo  - Programming/code files (right-click on files)
echo  - Folders (right-click on folder icons)
echo  - Folder backgrounds (right-click empty space in folders)
echo.
echo The entry will appear in BOTH the main context menu and "Show more options"
echo.
echo Supported file types:
echo %EXTENSIONS%
echo.
echo Windows Explorer has been restarted.
echo.
echo IMPORTANT: If the entry doesn't appear immediately:
echo 1. Close ALL File Explorer windows
echo 2. Open Task Manager and end all "Windows Explorer" tasks
echo 3. Restart your computer
echo.
pause