@echo off
echo Building Dear Future Me - APK and AAB
echo.

REM Check if Flutter is installed
flutter --version >nul 2>&1
if errorlevel 1 (
    echo Flutter not found! Installing Flutter first...
    echo Please install Flutter from: https://flutter.dev/docs/get-started/install/windows
    echo.
    pause
    exit /b 1
)

echo Flutter found! Building app...
echo.

REM Install dependencies
echo Installing dependencies...
flutter pub get
if errorlevel 1 (
    echo Failed to install dependencies
    pause
    exit /b 1
)

REM Check Flutter doctor
echo Checking Flutter setup...
flutter doctor
echo.

REM Build APK
echo Building Release APK...
flutter build apk --release
if errorlevel 1 (
    echo APK build failed
    pause
    exit /b 1
)

REM Build AAB
echo Building Release AAB...
flutter build appbundle --release
if errorlevel 1 (
    echo AAB build failed
    pause
    exit /b 1
)

echo.
echo Build completed successfully!
echo.
echo APK Location: build\app\outputs\flutter-apk\app-release.apk
echo AAB Location: build\app\outputs\bundle\release\app-release.aab
echo.

REM Open build folder
if exist "build\app\outputs\flutter-apk" (
    start explorer "build\app\outputs\flutter-apk"
)

echo Done! Your APK and AAB are ready.
pause