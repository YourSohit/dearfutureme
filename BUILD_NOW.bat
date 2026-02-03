@echo off
title Dear Future Me - APK & AAB Builder

echo ==========================================
echo    Dear Future Me - App Builder
echo ==========================================
echo.

REM Check if Flutter is in common locations
set FLUTTER_FOUND=0

if exist "C:\flutter\bin\flutter.exe" (
    set FLUTTER_FOUND=1
    set FLUTTER_PATH=C:\flutter\bin\flutter.bat
    echo ✅ Flutter found at C:\flutter
    goto :build
)

if exist "%LOCALAPPDATA%\Pub\Cache\hosted\pub.dev\flutter-3.16.0\bin\flutter.bat" (
    set FLUTTER_FOUND=1
    set FLUTTER_PATH=%LOCALAPPDATA%\Pub\Cache\hosted\pub.dev\flutter-3.16.0\bin\flutter.bat
    echo ✅ Flutter found in Pub cache
    goto :build
)

echo ❌ Flutter not found, downloading...
echo.

REM Download Flutter
powershell -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip' -OutFile 'flutter.zip'"

if exist "flutter.zip" (
    echo 📂 Extracting Flutter...
    powershell -Command "Expand-Archive -Path 'flutter.zip' -DestinationPath 'C:\' -Force"
    del flutter.zip
    set FLUTTER_FOUND=1
    set FLUTTER_PATH=C:\flutter\bin\flutter.bat
    echo ✅ Flutter installed!
) else (
    echo ❌ Failed to download Flutter
    pause
    exit /b 1
)

:build
echo.
echo 🏗️ Building Dear Future Me...
echo.

cd /d "%~dp0"

echo 📦 Installing dependencies...
"%FLUTTER_PATH%" pub get

echo 📱 Building APK...
"%FLUTTER_PATH%" build apk --release

if exist "build\app\outputs\flutter-apk\app-release.apk" (
    copy "build\app\outputs\flutter-apk\app-release.apk" "C:\Users\yours\Downloads\DearFutureMe.apk"
    echo ✅ APK created: DearFutureMe.apk
) else (
    echo ❌ APK build failed
)

echo 📦 Building AAB...
"%FLUTTER_PATH%" build appbundle --release

if exist "build\app\outputs\bundle\release\app-release.aab" (
    copy "build\app\outputs\bundle\release\app-release.aab" "C:\Users\yours\Downloads\DearFutureMe.aab"
    echo ✅ AAB created: DearFutureMe.aab
) else (
    echo ❌ AAB build failed
)

echo.
echo ==========================================
echo           BUILD COMPLETE!
echo ==========================================
echo.
echo 📱 APK file: C:\Users\yours\Downloads\DearFutureMe.apk
echo 📦 AAB file: C:\Users\yours\Downloads\DearFutureMe.aab
echo.

REM Open Downloads folder
start explorer "C:\Users\yours\Downloads"

echo 🎉 Dear Future Me app is ready!
echo.
echo Next steps:
echo 1. Install APK on Android device for testing
echo 2. Upload AAB to Google Play Console
echo 3. Set up Firebase project
echo.

pause