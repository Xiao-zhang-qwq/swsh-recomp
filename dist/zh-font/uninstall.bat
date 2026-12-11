@echo off
setlocal

echo Removing LARECOMP_FONT for the current user...

reg delete "HKCU\Environment" /v LARECOMP_FONT /f >nul 2>&1
if errorlevel 1 (
  echo Nothing to remove: LARECOMP_FONT was not set.
) else (
  echo Removed. SwSh Recomp goes back to choosing its own font.
)

echo.
echo Sign out and back in for the change to take effect everywhere.
echo.
pause
