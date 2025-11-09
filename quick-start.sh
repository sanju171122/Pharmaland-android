#!/bin/bash

echo "🚀 Pharmland Mobile - Quick Development Setup"
echo "============================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    echo "   Visit: https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js found: $(node -v)"

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed."
    exit 1
fi

echo "✅ npm found: $(npm -v)"

# Install dependencies
echo ""
echo "📦 Installing dependencies..."
npm install

# Check if Expo CLI is installed globally
if ! command -v expo &> /dev/null; then
    echo ""
    echo "📲 Installing Expo CLI..."
    npm install -g expo-cli
fi

# Install EAS CLI for building
if ! command -v eas &> /dev/null; then
    echo ""
    echo "🔨 Installing EAS CLI for building..."
    npm install -g eas-cli
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "============================================="
echo "📱 NEXT STEPS TO RUN ON YOUR PHONE:"
echo "============================================="
echo ""
echo "OPTION 1 - Quick Test with Expo Go (Recommended):"
echo "  1. Download 'Expo Go' app on your phone"
echo "  2. Run: npx expo start"
echo "  3. Scan the QR code with:"
echo "     - iOS: Camera app"
echo "     - Android: Expo Go app"
echo ""
echo "OPTION 2 - Build APK for Android:"
echo "  1. Create Expo account: https://expo.dev/signup"
echo "  2. Login: eas login"
echo "  3. Build: eas build --platform android --profile preview"
echo "  4. Download and install the APK on your phone"
echo ""
echo "OPTION 3 - Local Development:"
echo "  Run: npx expo start"
echo "  Press 'a' for Android emulator"
echo "  Press 'i' for iOS simulator (Mac only)"
echo ""
echo "⚠️  IMPORTANT: Update Firebase config in src/config/firebase.js"
echo ""
echo "============================================="
echo "Ready to start? Run: npx expo start"
echo "============================================="
