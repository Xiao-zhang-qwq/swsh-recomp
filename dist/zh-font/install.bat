@echo off
setlocal
cd /d "%~dp0"

set "FONT=%~dp0fonts\NotoSansSC-SemiBold.ttf"

if not exist "%FONT%" (
  echo [ERROR] Font file not found:
  echo   %FONT%
  echo Keep this script next to its "fonts" folder.
  pause
  exit /b 1
)

echo Installing the Chinese font for SwSh Recomp
echo   %FONT%
echo.

setx LARECOMP_FONT "%FONT%" >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Could not write the user environment variable.
  echo Run this as your normal user ^(no administrator rights needed^).
  pause
  exit /b 1
)

echo Done. LARECOMP_FONT is set for this Windows user.
echo.
echo Next:
echo   1. Close SwShRecomp.exe if it is running.
echo   2. Start it by double-clicking SwShRecomp.exe.
echo.
echo If the game still shows the old font, sign out and back in once,
echo so that Explorer picks up the new variable.
echo.
pause
