@echo off
chcp 65001 >nul
setlocal
set "APP_FILE=%~dp0index.html"
set "APP_URL=file:///%APP_FILE:\=/%"

:: Try Supermium (best modern 32-bit browser for Windows 8)
if exist "%ProgramFiles%\Supermium\chrome.exe" (
    start "" "%ProgramFiles%\Supermium\chrome.exe" --app="%APP_URL%" --window-size=980,720
    exit /b 0
)
if exist "%LOCALAPPDATA%\Supermium\Application\chrome.exe" (
    start "" "%LOCALAPPDATA%\Supermium\Application\chrome.exe" --app="%APP_URL%" --window-size=980,720
    exit /b 0
)

:: Try Chrome (supports --app desktop mode)
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (
    start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app="%APP_URL%" --window-size=980,720
    exit /b 0
)
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" (
    start "" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" --app="%APP_URL%" --window-size=980,720
    exit /b 0
)

:: Try Microsoft Edge
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (
    start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" --app="%APP_URL%" --window-size=980,720
    exit /b 0
)

:: Try Firefox 115 ESR (Windows 8 32-bit)
if exist "%ProgramFiles%\Mozilla Firefox\firefox.exe" (
    start "" "%ProgramFiles%\Mozilla Firefox\firefox.exe" "%APP_URL%"
    exit /b 0
)
if exist "%ProgramFiles(x86)%\Mozilla Firefox\firefox.exe" (
    start "" "%ProgramFiles(x86)%\Mozilla Firefox\firefox.exe" "%APP_URL%"
    exit /b 0
)

:: Fallback: open with default Windows browser
start "" "%APP_FILE%"
exit /b 0
