@echo off
chcp 65001 >nul
setlocal
set "TIKTOK_URL=https://www.tiktok.com"
set "PERF_FLAGS=--disable-gpu --renderer-process-limit=2 --process-per-site --disk-cache-size=104857600 --disable-features=OptimizationHints,Translate --autoplay-policy=no-user-gesture-required"

:: Fallback launcher for old Windows 8 GPU drivers that cause stuttering or black/green video frames
if exist "%ProgramFiles%\Supermium\chrome.exe" (
    start "" "%ProgramFiles%\Supermium\chrome.exe" --app="%TIKTOK_URL%" --window-size=420,720 %PERF_FLAGS%
    exit /b 0
)
if exist "%LOCALAPPDATA%\Supermium\Application\chrome.exe" (
    start "" "%LOCALAPPDATA%\Supermium\Application\chrome.exe" --app="%TIKTOK_URL%" --window-size=420,720 %PERF_FLAGS%
    exit /b 0
)
if exist "%ProgramFiles(x86)%\Supermium\chrome.exe" (
    start "" "%ProgramFiles(x86)%\Supermium\chrome.exe" --app="%TIKTOK_URL%" --window-size=420,720 %PERF_FLAGS%
    exit /b 0
)
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (
    start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app="%TIKTOK_URL%" --window-size=420,720 %PERF_FLAGS%
    exit /b 0
)
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" (
    start "" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" --app="%TIKTOK_URL%" --window-size=420,720 %PERF_FLAGS%
    exit /b 0
)
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (
    start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" --app="%TIKTOK_URL%" --window-size=420,720 %PERF_FLAGS%
    exit /b 0
)
start "" "%TIKTOK_URL%"
exit /b 0
