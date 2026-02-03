#!/bin/bash

echo "=== Dear Future Me - APK & AAB Builder ==="
echo "This script creates installable APK and AAB files"
echo

# Install Flutter if not present
if ! command -v flutter &> /dev/null; then
    echo "📦 Installing Flutter SDK..."
    
    # Create flutter directory
    mkdir -p /c/Users/yours/flutter
    
    # Download Flutter for Windows
    cd /c/Users/yours
    curl -L -o flutter.zip "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip" --connect-timeout 60 --max-time 300
    
    if [ -f "flutter.zip" ]; then
        echo "📂 Extracting Flutter..."
        unzip -q flutter.zip
        
        # Add Flutter to PATH for this session
        export PATH="$PWD/flutter/bin:$PATH"
        
        echo "✅ Flutter installed successfully!"
    else
        echo "❌ Failed to download Flutter"
        exit 1
    fi
fi

# Build the app
cd /c/Users/yours/Downloads/DearFutureMe

echo "🔧 Installing dependencies..."
export PATH="/c/Users/yours/flutter/bin:$PATH"
flutter pub get

echo "🏗️ Building APK..."
flutter build apk --release

echo "🏗️ Building AAB..."
flutter build appbundle --release

echo
echo "✅ BUILD COMPLETE!"
echo

# Find and copy to Downloads
APK_PATH="build/app/outputs/flutter-apk/app-release.apk"
AAB_PATH="build/app/outputs/bundle/release/app-release.aab"

if [ -f "$APK_PATH" ]; then
    cp "$APK_PATH" /c/Users/yours/Downloads/DearFutureMe.apk
    echo "📱 APK saved to: Downloads/DearFutureMe.apk"
else
    echo "❌ APK build failed"
fi

if [ -f "$AAB_PATH" ]; then
    cp "$AAB_PATH" /c/Users/yours/Downloads/DearFutureMe.aab
    echo "📦 AAB saved to: Downloads/DearFutureMe.aab"
else
    echo "❌ AAB build failed"
fi

echo
echo "🎉 Dear Future Me app is ready!"
echo "📱 APK for direct install: DearFutureMe.apk"
echo "📦 AAB for Play Store: DearFutureMe.aab"