@echo off
setlocal
rem Chromium's sandbox can't start electron.exe from a \\wsl.localhost path
rem (GPU error_code=18), so run a local copy of Electron against the app folder.

set "APPDIR=%~dp0."
set "SRC=%~dp0node_modules\electron\dist"
set "ELECTRON=%LOCALAPPDATA%\nc-gdrive\electron"

echo Starting Norton Commander Clone...

if not exist "%SRC%\electron.exe" (
    echo Windows Electron not found. Installing dependencies...
    pushd "%~dp0"
    if not exist node_modules call npm install
    rem Electron 42+ no longer downloads its binary during npm install
    call npx install-electron
    popd
    if not exist "%SRC%\electron.exe" goto :error
)

rem Copy Electron locally on first run or when its version changes
set "WANT=" & set "HAVE="
set /p WANT=<"%SRC%\version"
if exist "%ELECTRON%\version" set /p HAVE=<"%ELECTRON%\version"
if not "%WANT%"=="%HAVE%" (
    echo Copying Electron %WANT% to %ELECTRON% ...
    robocopy "%SRC%" "%ELECTRON%" /MIR /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 goto :error
)

"%ELECTRON%\electron.exe" "%APPDIR%"
if errorlevel 1 goto :error
exit /b 0

:error
echo.
echo Error launching application!
pause
exit /b 1
