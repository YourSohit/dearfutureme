#!/bin/bash

echo "Building Dear Future Me - APK and AAB"
echo

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "Flutter not found! Please install Flutter first:"
    echo "https://flutter.dev/docs/get-started/install"
    echo
    exit 1
fi

echo "Flutter found! Building app..."
echo

# Install dependencies
echo "Installing dependencies..."
flutter pub get
if [ $? -ne 0 ]; then
    echo "Failed to install dependencies"
    exit 1
fi

# Check Flutter setup
echo "Checking Flutter setup..."
flutter doctor
echo

# Build APK
echo "Building Release APK..."
flutter build apk --release
if [ $? -ne 0 ]; then
    echo "APK build failed"
    exit 1
fi

# Build AAB
echo "Building Release AAB..."
flutter build appbundle --release
if [ $? -ne 0 ]; then
    echo "AAB build failed"
    exit 1
fi

echo
echo "Build completed successfully!"
echo
echo "APK Location: build/app/outputs/flutter-apk/app-release.apk"
echo "AAB Location: build/app/outputs/bundle/release/app-release.aab"
echo

# Open build folder
if [ -d "build/app/outputs/flutter-apk" ]; then
    open "build/app/outputs/flutter-apk"
fi

echo "Done! Your APK and AAB are ready."