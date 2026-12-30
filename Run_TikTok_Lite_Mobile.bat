@echo off
chcp 65001 >nul
setlocal

:: TikTok Lite Mobile-style launcher for Windows 8 (32-bit)
:: Uses a clean isolated profile so it stays ultra-light and fast like mobile TikTok Lite.
set "TIKTOK_URL=https://www.tiktok.com/"
set "PROFILE_DIR=%LOCALAPPDATA%\TikTokLiteWin8"
set "MOBILE_UA=Mozilla/5.0 (Linux; Android 13; SM-A536B) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"
set "BROWSER="

if exist "%ProgramFiles%\Supermium\chrome.exe" set "BROWSER=%ProgramFiles%\Supermium\chrome.exe" & goto :FOUND
if exist "%LOCALAPPDATA%\Supermium\Application\chrome.exe" set "BROWSER=%LOCALAPPDATA%\Supermium\Application\chrome.exe" & goto :FOUND
if exist "%ProgramFiles(x86)%\Supermium\chrome.exe" set "BROWSER=%ProgramFiles(x86)%\Supermium\chrome.exe" & goto :FOUND
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles%\Google\Chrome\Application\chrome.exe" & goto :FOUND
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" & goto :FOUND
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" & goto :FOUND

:: Firefox 115 ESR fallback
if exist "%ProgramFiles%\Mozilla Firefox\firefox.exe" set "FF=%ProgramFiles%\Mozilla Firefox\firefox.exe" & goto :FIREFOX
if exist "%ProgramFiles(x86)%\Mozilla Firefox\firefox.exe" set "FF=%ProgramFiles(x86)%\Mozilla Firefox\firefox.exe" & goto :FIREFOX

:: Default browser fallback
echo For the best TikTok Lite mobile experience on Windows 8 (32-bit), install Supermium (32-bit):
echo https://github.com/win32ss/supermium/releases
start "" "%TIKTOK_URL%"
exit /b 0

:FOUND
if not exist "%PROFILE_DIR%" mkdir "%PROFILE_DIR%" >nul 2>&1
start "" "%BROWSER%" ^
  --app="%TIKTOK_URL%" ^
  --user-data-dir="%PROFILE_DIR%" ^
  --user-agent="%MOBILE_UA%" ^
  --window-size=400,760 ^
  --renderer-process-limit=2 ^
  --process-per-site ^
  --disk-cache-size=104857600 ^
  --disable-features=OptimizationHints,Translate ^
  --autoplay-policy=no-user-gesture-required
exit /b 0

:FIREFOX
start "" "%FF%" --new-window "%TIKTOK_URL%"
exit /b 0
