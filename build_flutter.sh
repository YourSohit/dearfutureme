#!/bin/bash

echo "=== Dear Future Me - Build Script ==="
echo "This script will build both APK and AAB for your app"
echo

# Check if we can use existing Flutter or create alternative build
if command -v flutter &> /dev/null; then
    echo "✅ Flutter found, building..."
    
    cd /c/Users/yours/DearFutureMe
    
    echo "📦 Installing dependencies..."
    flutter pub get
    
    echo "🔍 Checking setup..."
    flutter doctor
    
    echo "🏗️ Building APK..."
    flutter build apk --release
    
    echo "🏗️ Building AAB..."
    flutter build appbundle --release
    
    echo
    echo "✅ Build Complete!"
    echo "APK Location: build/app/outputs/flutter-apk/app-release.apk"
    echo "AAB Location: build/app/outputs/bundle/release/app-release.aab"
    
else
    echo "❌ Flutter not found. Please install Flutter first:"
    echo "1. Download: https://flutter.dev/docs/get-started/install/windows"
    echo "2. Extract to C:\\flutter"
    echo "3. Add C:\\flutter\\bin to PATH"
    echo "4. Run: flutter doctor"
    echo
    echo "Then run this script again."
    
    # Create a batch file for easy installation
    cat > /c/Users/yours/DearFutureMe/install_flutter.bat << 'EOF'
@echo off
echo Installing Flutter for Dear Future Me...
echo.

REM Download Flutter
echo Downloading Flutter SDK...
powershell -Command "Invoke-WebRequest -Uri 'https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip' -OutFile 'flutter.zip'"

REM Extract Flutter
echo Extracting Flutter SDK...
powershell -Command "Expand-Archive -Path 'flutter.zip' -DestinationPath 'C:\' -Force"

REM Add to PATH
echo Adding Flutter to PATH...
setx PATH "%PATH%;C:\flutter\bin"

REM Check Flutter
echo Checking Flutter installation...
C:\flutter\bin\flutter doctor

echo.
echo Flutter installed! Please restart your terminal and run build.bat
EOF
    
    echo "📝 Created install_flutter.bat for easy installation"
fi