@echo off
echo === Dear Future Me - Flutter Installer & Builder ===
echo.

REM Check if Flutter exists
if exist "C:\flutter\bin\flutter.exe" (
    echo ✅ Flutter found, building app...
    goto :build
) else (
    echo ❌ Flutter not found, installing now...
    goto :install
)

:install
echo 📦 Downloading Flutter SDK (this may take a few minutes)...
powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip' -OutFile 'flutter.zip'}"

echo 📂 Extracting Flutter SDK...
powershell -Command "Expand-Archive -Path 'flutter.zip' -DestinationPath 'C:\' -Force"

echo 🗑️ Cleaning up...
del flutter.zip

echo 🔧 Setting up Flutter...
setx PATH "%PATH%;C:\flutter\bin" /M

echo ⚡ Flutter installed!
echo.

:build
cd /d "%~dp0"

echo 📦 Installing app dependencies...
C:\flutter\bin\flutter.bat pub get

echo 🔍 Checking Flutter setup...
C:\flutter\bin\flutter.bat doctor

echo.
echo 🏗️ Building Release APK...
C:\flutter\bin\flutter.bat build apk --release

echo 🏗️ Building Release AAB...
C:\flutter\bin\flutter.bat build appbundle --release

echo.
echo ✅ BUILD COMPLETE!
echo.
echo 📱 APK File: %~dp0build\app\outputs\flutter-apk\app-release.apk
echo 📦 AAB File: %~dp0build\app\outputs\bundle\release\app-release.aab
echo.

REM Open build folder
if exist "%~dp0build\app\outputs\flutter-apk" (
    echo 📂 Opening build folder...
    explorer "%~dp0build\app\outputs\flutter-apk"
)

echo 🎉 Dear Future Me app is ready for distribution!
echo.
echo 📋 Next Steps:
echo 1. Install APK on your device for testing
echo 2. Upload AAB to Google Play Console
echo 3. Set up Firebase project (see FIREBASE_SETUP.md)
echo.

pause