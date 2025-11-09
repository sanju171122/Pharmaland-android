#!/bin/bash

echo "================================================="
echo "   📱 Pharmland Mobile - Android Build Helper"
echo "================================================="
echo ""
echo "This script will help you build an Android APK"
echo "without dealing with iOS complications."
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if EAS CLI is installed
if ! command -v eas &> /dev/null; then
    echo -e "${YELLOW}📦 Installing EAS CLI...${NC}"
    npm install -g eas-cli
fi

# Check if logged in to Expo
echo -e "${YELLOW}🔐 Checking Expo login status...${NC}"
eas whoami &> /dev/null
if [ $? -ne 0 ]; then
    echo -e "${YELLOW}Please log in to your Expo account:${NC}"
    echo "Don't have an account? Sign up at: https://expo.dev/signup"
    eas login
fi

echo ""
echo -e "${GREEN}✅ Prerequisites checked!${NC}"
echo ""
echo "================================================="
echo "   Choose Build Type:"
echo "================================================="
echo ""
echo "1) Development Build (with Expo Dev Client)"
echo "2) Preview Build (Standalone APK)"
echo "3) Production Build (for Google Play)"
echo "4) Just run with Expo Go (no build)"
echo ""
read -p "Enter your choice (1-4): " choice

case $choice in
    1)
        echo -e "${YELLOW}🔨 Building development APK...${NC}"
        eas build --platform android --profile development
        ;;
    2)
        echo -e "${YELLOW}🔨 Building preview APK...${NC}"
        echo "This will create a standalone APK you can install on any Android device."
        eas build --platform android --profile preview
        ;;
    3)
        echo -e "${YELLOW}🔨 Building production AAB...${NC}"
        echo "This creates an Android App Bundle for Google Play Store."
        eas build --platform android --profile production
        ;;
    4)
        echo -e "${GREEN}🚀 Starting Expo development server...${NC}"
        echo ""
        echo "To test on your phone:"
        echo "1. Install 'Expo Go' from Google Play Store"
        echo "2. Scan the QR code that appears"
        echo ""
        npx expo start
        ;;
    *)
        echo -e "${RED}Invalid choice. Exiting.${NC}"
        exit 1
        ;;
esac

echo ""
echo "================================================="
echo -e "${GREEN}   Build process started!${NC}"
echo "================================================="
echo ""
echo "What happens next:"
echo "1. EAS will prepare your build in the cloud"
echo "2. You'll get a URL to monitor progress"
echo "3. Once complete, you'll get a download link"
echo "4. Download the APK on your Android phone"
echo "5. Enable 'Install Unknown Apps' in settings"
echo "6. Install and run your app!"
echo ""
echo "Build usually takes 10-15 minutes. ☕"
echo ""
