@echo off
setlocal

cd /d "%~dp0sistema_ocorrencias_administrativas-main"

set "PATH=C:\Users\duarte.jeziel\Documents\Codex\flutter-bin;C:\Users\duarte.jeziel\Documents\Codex\flutter-sdk\bin;%PATH%"
set "PUB_CACHE=C:\Users\duarte.jeziel\Documents\Codex\pub-cache"
set "APPDATA=C:\Users\duarte.jeziel\Documents\Codex\appdata"
set "LOCALAPPDATA=C:\Users\duarte.jeziel\Documents\Codex\localappdata"
set "GIT_CONFIG_GLOBAL=C:\Users\duarte.jeziel\Documents\Codex\gitconfig"
set "FLUTTER_PREBUILT_ENGINE_VERSION=a10d8ac38de835021c8d2f920dbf50a920ccc030"
set "FLUTTER_ALREADY_LOCKED=true"
set "CHROME_EXECUTABLE=C:\Program Files\Google\Chrome\Application\chrome.exe"

flutter pub get
if errorlevel 1 pause & exit /b 1

flutter analyze
if errorlevel 1 pause & exit /b 1

flutter run -d chrome
pause
