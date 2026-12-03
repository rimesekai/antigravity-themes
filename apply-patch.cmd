@echo off
setlocal
echo ========================================================
echo   Antigravity Themes Fork Patcher (app.asar)
echo ========================================================
echo.
echo This will close Antigravity, patch app.asar from this repo,
echo and reopen Antigravity.
echo.
pause
echo Closing Antigravity...
taskkill /F /IM Antigravity.exe >nul 2>&1
ping -n 3 127.0.0.1 >nul
echo Applying patch...
set "NODE_EXE=node"
where node >nul 2>&1 || set "NODE_EXE=C:\Program Files\nodejs\node.exe"
"%NODE_EXE%" "%~dp0bin\cli.mjs" patch-asar
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Patch failed. Please close Antigravity completely and try again.
    pause
    exit /b 1
)
echo.
echo Launching Antigravity...
explorer.exe "%LOCALAPPDATA%\Programs\Antigravity\Antigravity.exe"
echo Done! You can safely close this window now.
ping -n 3 127.0.0.1 >nul
