@echo off
chcp 65001 >nul
setlocal
set "TIKTOK_URL=https://www.tiktok.com"
set "PERF_FLAGS=--renderer-process-limit=2 --process-per-site --disk-cache-size=104857600 --disable-features=OptimizationHints,Translate --autoplay-policy=no-user-gesture-required"

:: 1) Supermium (Best up-to-date Chromium 32-bit browser for Windows 8)
if exist "%ProgramFiles%\Supermium\chrome.exe" (
    start "" "%ProgramFiles%\Supermium\chrome.exe" --app="%TIKTOK_URL%" --window-size=460,780 %PERF_FLAGS%
    exit /b 0
)
if exist "%LOCALAPPDATA%\Supermium\Application\chrome.exe" (
    start "" "%LOCALAPPDATA%\Supermium\Application\chrome.exe" --app="%TIKTOK_URL%" --window-size=460,780 %PERF_FLAGS%
    exit /b 0
)
if exist "%ProgramFiles(x86)%\Supermium\chrome.exe" (
    start "" "%ProgramFiles(x86)%\Supermium\chrome.exe" --app="%TIKTOK_URL%" --window-size=460,780 %PERF_FLAGS%
    exit /b 0
)

:: 2) Google Chrome (App mode)
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (
    start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app="%TIKTOK_URL%" --window-size=460,780 %PERF_FLAGS%
    exit /b 0
)
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" (
    start "" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" --app="%TIKTOK_URL%" --window-size=460,780 %PERF_FLAGS%
    exit /b 0
)

:: 3) Microsoft Edge (App mode)
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (
    start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" --app="%TIKTOK_URL%" --window-size=460,780 %PERF_FLAGS%
    exit /b 0
)

:: 4) Firefox 115 ESR (Windows 8 32-bit)
if exist "%ProgramFiles%\Mozilla Firefox\firefox.exe" (
    start "" "%ProgramFiles%\Mozilla Firefox\firefox.exe" --new-window "%TIKTOK_URL%"
    exit /b 0
)
if exist "%ProgramFiles(x86)%\Mozilla Firefox\firefox.exe" (
    start "" "%ProgramFiles(x86)%\Mozilla Firefox\firefox.exe" --new-window "%TIKTOK_URL%"
    exit /b 0
)

:: 5) Fallback: open in default browser
echo For the smoothest TikTok experience on Windows 8 (32-bit), install Supermium (32-bit):
echo https://github.com/win32ss/supermium/releases
start "" "%TIKTOK_URL%"
exit /b 0
