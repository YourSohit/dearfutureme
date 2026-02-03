# Firebase Setup Instructions

## 1. Create Firebase Project
1. Go to https://console.firebase.google.com
2. Click "Add project"
3. Name: `dear-future-me-app`
4. Enable Google Analytics (optional for now)

## 2. Enable Services
### Authentication
- Go to Authentication → Sign-in method
- Enable "Anonymous" provider
- Enable "Email/Password" provider (for future use)

### Firestore Database
- Go to Firestore Database → Create database
- Start in test mode (we'll add security rules)
- Choose a location

### Cloud Functions
- Go to Functions → Get started
- Node.js 18 runtime

### Cloud Messaging
- Go to Cloud Messaging → Get started
- Copy Server Key and Sender ID

## 3. Add Firebase to Flutter App

### Method 1: Firebase CLI (Recommended)
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase in project
cd DearFutureMe
firebase init hosting
firebase init functions
firebase init firestore
```

### Method 2: FlutterFire CLI
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

## 4. Update Configuration

### Replace Firebase Options
Edit `lib/firebase_options.dart`:
```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'your-actual-android-api-key',
  appId: 'your-actual-android-app-id',
  messagingSenderId: 'your-actual-sender-id',
  projectId: 'dear-future-me-app',
  storageBucket: 'dear-future-me-app.appspot.com',
);
```

### Add google-services.json
1. In Firebase Console → Project Settings → General
2. Add Android app with package name: `com.dearfutureme.app`
3. Download `google-services.json`
4. Place in `android/app/`

## 5. Deploy Cloud Functions
```bash
cd firebase/functions
npm install

cd ..
firebase deploy --only functions
```

## 6. Test Everything
```bash
flutter pub get
flutter run
```

## 7. Security Rules
Deploy the Firestore rules included in the project:
```bash
firebase deploy --only firestore:rules
```

That's it! Your Firebase backend is ready for the Dear Future Me app.