# 📱 Pharmland Mobile App - Development Build Setup Guide

## Quick Start Options

### Option 1: Expo Go App (Easiest - Recommended for Quick Testing)

1. **Install Expo Go on your phone:**
   - **iOS:** Download "Expo Go" from App Store
   - **Android:** Download "Expo Go" from Google Play Store

2. **On your development machine:**
   ```bash
   # Navigate to project folder
   cd pharmland-mobile
   
   # Install dependencies
   npm install
   
   # Start the development server
   npx expo start
   ```

3. **Connect your phone:**
   - Make sure your phone and computer are on the same WiFi network
   - **iOS:** Open Camera app and scan the QR code shown in terminal
   - **Android:** Open Expo Go app and scan the QR code

---

## Option 2: EAS Build (Professional Development Build)

This creates a custom development build with all native modules.

### Step 1: Install EAS CLI
```bash
npm install -g eas-cli
```

### Step 2: Configure Your Project

1. **Login to Expo account:**
   ```bash
   eas login
   # Create account at https://expo.dev if you don't have one
   ```

2. **Configure EAS:**
   ```bash
   cd pharmland-mobile
   eas build:configure
   ```

### Step 3: Update app.json for EAS

Add this to your `app.json`:

```json
{
  "expo": {
    ...existing config...,
    "extra": {
      "eas": {
        "projectId": "your-project-id"
      }
    },
    "owner": "your-expo-username"
  }
}
```

### Step 4: Create eas.json

Create `eas.json` in your project root:

```json
{
  "cli": {
    "version": ">= 5.0.0"
  },
  "build": {
    "development": {
      "developmentClient": true,
      "distribution": "internal",
      "android": {
        "buildType": "apk"
      },
      "ios": {
        "simulator": false
      }
    },
    "preview": {
      "distribution": "internal",
      "android": {
        "buildType": "apk"
      }
    },
    "production": {}
  },
  "submit": {
    "production": {}
  }
}
```

### Step 5: Build for Your Platform

#### For Android:
```bash
# Create development build APK
eas build --platform android --profile development

# Or create preview APK (without dev client)
eas build --platform android --profile preview
```

#### For iOS:
```bash
# You need an Apple Developer Account ($99/year)
eas build --platform ios --profile development
```

### Step 6: Install on Your Device

#### Android:
1. Once build completes, you'll get a download link
2. Download the APK on your Android phone
3. Enable "Install from Unknown Sources" in Settings
4. Install the APK

#### iOS:
1. You need to register your device UDID first:
   ```bash
   eas device:create
   ```
2. Build for registered devices:
   ```bash
   eas build --platform ios --profile development
   ```
3. Install using provided link

---

## Option 3: Local Build (Advanced)

### For Android (Windows/Mac/Linux):

1. **Install Android Studio** and set up Android SDK

2. **Set environment variables:**
   ```bash
   export ANDROID_HOME=$HOME/Android/Sdk
   export PATH=$PATH:$ANDROID_HOME/emulator
   export PATH=$PATH:$ANDROID_HOME/tools
   export PATH=$PATH:$ANDROID_HOME/tools/bin
   export PATH=$PATH:$ANDROID_HOME/platform-tools
   ```

3. **Create local build:**
   ```bash
   cd pharmland-mobile
   npx expo prebuild
   cd android
   ./gradlew assembleDebug
   ```

4. **Install on device:**
   - Enable USB Debugging on your Android phone
   - Connect via USB
   ```bash
   adb install app/build/outputs/apk/debug/app-debug.apk
   ```

### For iOS (Mac only):

1. **Install Xcode** from App Store

2. **Create local build:**
   ```bash
   cd pharmland-mobile
   npx expo prebuild
   cd ios
   pod install
   ```

3. **Open in Xcode:**
   ```bash
   open pharmland.xcworkspace
   ```

4. **Select your device** and click Run

---

## 🔧 Troubleshooting

### Common Issues:

1. **"Metro bundler not running"**
   ```bash
   npx expo start --clear
   ```

2. **"Network error"**
   - Ensure phone and computer are on same WiFi
   - Try using tunnel:
   ```bash
   npx expo start --tunnel
   ```

3. **Build fails with Firebase error**
   - Make sure you've added your Firebase config
   - Add google-services.json (Android) or GoogleService-Info.plist (iOS)

4. **iOS build requires Apple Developer Account**
   - Use Expo Go for testing without account
   - Or use Android for development

---

## 📱 Quick Development Setup (Recommended Path)

For fastest development setup:

1. **Use Expo Go initially:**
   ```bash
   npm install
   npx expo start
   ```
   Scan QR code with Expo Go app

2. **When ready for custom build:**
   ```bash
   eas build --platform android --profile preview
   ```
   Download and install APK

3. **For production:**
   ```bash
   eas build --platform android --profile production
   eas build --platform ios --profile production
   ```

---

## 🔐 Firebase Configuration for Mobile

Before running, update `/src/config/firebase.js`:

```javascript
const firebaseConfig = {
  apiKey: "your-actual-api-key",
  authDomain: "your-project.firebaseapp.com",
  projectId: "your-project-id",
  storageBucket: "your-project.appspot.com",
  messagingSenderId: "your-sender-id",
  appId: "your-app-id"
};
```

Get these values from:
1. Go to Firebase Console
2. Select your project
3. Click gear icon → Project Settings
4. Scroll to "Your apps" section
5. Copy configuration

---

## 📲 Share Development Build

To share with team members:

1. **Build APK:**
   ```bash
   eas build --platform android --profile preview
   ```

2. **Share the download link** or APK file

3. Team members install by:
   - Downloading APK
   - Enabling "Unknown Sources"
   - Installing APK

---

## Need Help?

- Expo Documentation: https://docs.expo.dev
- EAS Build: https://docs.expo.dev/build/introduction
- Firebase Setup: https://firebase.google.com/docs/react-native/setup
