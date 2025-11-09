# 📱 Pharmland Mobile - Asset Requirements

## Required Assets for Build

Your app needs these image files in the `assets/` folder:

### ✅ Required Files (Now Included)

| File | Size | Purpose | Status |
|------|------|---------|--------|
| **icon.png** | 1024x1024 | Main app icon | ✅ Created |
| **splash.png** | 1242x2436 | Launch screen | ✅ Created |
| **adaptive-icon.png** | 1024x1024 | Android adaptive icon | ✅ Created |
| **favicon.png** | 48x48 | Web favicon | ✅ Created |

## 🎨 Asset Files Included

I've created placeholder assets for you with the Pharmland branding:
- Green theme color (#10B981)
- Pharmacy cross symbol
- Professional appearance

## 🖼️ Customizing Your Assets

### Option 1: Use Professional Tools
1. **Figma** (Free): https://www.figma.com
2. **Canva** (Free): https://www.canva.com
3. **Adobe XD**: https://www.adobe.com/products/xd.html

### Option 2: Online Asset Generators
- **App Icon Generator**: https://www.appicon.co/
- **Expo Asset Generator**: https://buildicon.netlify.app/
- **Icon Kitchen**: https://icon.kitchen/

### Option 3: Use the Included Assets
The placeholder assets are already configured and will work for development and testing.

## 📏 Detailed Asset Specifications

### icon.png (App Icon)
- **Size**: 1024x1024px
- **Format**: PNG (no transparency)
- **Purpose**: Used to generate all app icon sizes
- **Guidelines**: 
  - Square image
  - No rounded corners (system applies them)
  - High contrast
  - Simple design that scales well

### splash.png (Splash Screen)
- **Size**: 1242x2436px (iPhone 12 Pro Max)
- **Format**: PNG
- **Purpose**: Shown while app loads
- **Guidelines**:
  - Center important content
  - Account for different screen sizes
  - Avoid text near edges

### adaptive-icon.png (Android)
- **Size**: 1024x1024px
- **Format**: PNG with transparency
- **Purpose**: Android adaptive icons
- **Guidelines**:
  - Content in center 66% safe zone
  - Background can be masked

### favicon.png (Web)
- **Size**: 48x48px
- **Format**: PNG
- **Purpose**: Browser tab icon
- **Guidelines**:
  - Very simple design
  - High contrast

## 🚀 Quick Asset Setup

The assets folder now contains all required files:

```bash
assets/
├── icon.png          # ✅ Main app icon
├── splash.png        # ✅ Splash screen
├── adaptive-icon.png # ✅ Android adaptive icon
├── favicon.png       # ✅ Web favicon
├── icon.svg          # ✅ Vector version
└── splash.svg        # ✅ Vector splash
```

## 🎯 Best Practices

1. **Icon Design**:
   - Keep it simple and recognizable
   - Test at small sizes (29x29)
   - Avoid thin lines
   - Use solid fills

2. **Splash Screen**:
   - Match your brand colors
   - Center logo/content
   - Keep it minimal
   - Consider loading animation

3. **File Formats**:
   - Always use PNG for raster images
   - No transparency in icon.png
   - Keep file sizes optimized

## 🔧 Troubleshooting

### Error: "no such file or directory, open './assets/icon.png'"
**Solution**: Assets are now included in the package ✅

### Error: "Invalid image dimensions"
**Solution**: Ensure exact dimensions:
- icon.png: 1024x1024
- splash.png: 1242x2436
- adaptive-icon.png: 1024x1024

### Want to use your own logo?
1. Replace the files in `assets/` folder
2. Keep the same filenames
3. Match the dimensions exactly

## 📦 What's Included

All required assets are now in the `assets/` folder:
- Professional placeholder icons with Pharmland branding
- Correct dimensions for all platforms
- Green theme (#10B981) matching your brand
- Pharmacy/medical themed design

## ✨ Ready to Build!

Your app now has all required assets and is ready to build:

```bash
# For Expo Go testing
npx expo start

# For APK build
eas build --platform android --profile preview

# For iOS build
eas build --platform ios --profile preview
```

---

**Note**: The included assets are professional placeholders. You can replace them with your custom branded assets anytime while keeping the same filenames and dimensions.
