@echo off
REM HotRod Wireshark Dissector Installation Script
REM For Windows

setlocal

set SCRIPT_DIR=%~dp0
set PROJECT_DIR=%SCRIPT_DIR%..
set DISSECTOR_FILE=%PROJECT_DIR%\src\hotrod.lua
set PLUGIN_DIR=%APPDATA%\Wireshark\plugins

echo HotRod Wireshark Dissector Installer
echo =====================================
echo.

REM Check if dissector file exists
if not exist "%DISSECTOR_FILE%" (
    echo Error: Dissector file not found at %DISSECTOR_FILE%
    exit /b 1
)

REM Create plugin directory if it doesn't exist
echo Creating plugin directory: %PLUGIN_DIR%
if not exist "%PLUGIN_DIR%" mkdir "%PLUGIN_DIR%"

REM Copy dissector
echo Copying hotrod.lua to %PLUGIN_DIR%
copy /Y "%DISSECTOR_FILE%" "%PLUGIN_DIR%\"

echo.
echo Installation complete!
echo.
echo Next steps:
echo 1. Open Wireshark
echo 2. Reload Lua plugins: Ctrl+Shift+L (or restart Wireshark)
echo 3. Verify installation: Help -^> About Wireshark -^> Plugins tab
echo.
echo To use the dissector:
echo - Capture traffic on port 11222 (default HotRod port)
echo - Or use the heuristic dissector to auto-detect HotRod on any port
echo.
echo For more information, see: https://github.com/rigazilla/hotrod-dissector
echo.

pause
