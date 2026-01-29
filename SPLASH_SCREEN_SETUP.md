# Splash Screen Setup Instructions

## Overview
The app now includes a splash screen with:
- **Motley Crew logo** (centered)
- **"Lyric Library" text** below the logo
- **Background color**: #1c3965 (dark blue)
- **2-second display** before transitioning to main app

## ✅ What's Already Done

1. ✅ **SplashView.swift** created in `Views/` folder
2. ✅ **LyricsApp.swift** updated to show SplashView first
3. ✅ **Image asset** configuration created in Assets.xcassets
4. ✅ **Background color** set to #1c3965

## 📋 Final Step: Add the Logo Image

### Option 1: Using Xcode (Recommended)

1. **Open the project** in Xcode:
   ```bash
   cd LyricsLibrary
   open LyricsLibrary.xcodeproj
   ```

2. **In Xcode's Project Navigator**, navigate to:
   ```
   LyricsLibrary → Assets.xcassets → MotleyCrewLogo
   ```

3. **Drag and drop** your Motley Crew logo image (PNG format) into the **1x** slot

4. **Build and Run** (Cmd+R)

### Option 2: Using Finder

1. **Save your logo** as `motley-crew-logo.png`

2. **Copy it** to this location:
   ```bash
   cp /path/to/your/motley-crew-logo.png \
      LyricsLibrary/LyricsLibrary/Assets.xcassets/MotleyCrewLogo.imageset/
   ```

3. **Open in Xcode** and build

## 🎨 Splash Screen Details

### Current Configuration
- **Logo**: Scales to fit with max width of 600pt
- **Text**: "Lyric Library" in white, title2 font
- **Background**: #1c3965 (RGB: 28, 57, 101)
- **Duration**: 2 seconds
- **Transition**: Smooth fade animation

### File Locations
```
LyricsLibrary/
├── LyricsLibrary/
│   ├── LyricsApp.swift                    # Updated to use SplashView
│   ├── Views/
│   │   └── SplashView.swift               # NEW: Splash screen view
│   └── Assets.xcassets/
│       └── MotleyCrewLogo.imageset/
│           ├── Contents.json              # Image asset config
│           └── motley-crew-logo.png       # ← ADD YOUR LOGO HERE
```

## 🔧 Customization Options

### Change Splash Duration
Edit `SplashView.swift`, line with `asyncAfter`:
```swift
DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) { // 3 seconds instead of 2
```

### Change Background Color
Edit `SplashView.swift`, the Color line:
```swift
Color(red: 0x1c / 255.0, green: 0x39 / 255.0, blue: 0x65 / 255.0)
// Change hex values: 0x1c (red), 0x39 (green), 0x65 (blue)
```

### Change Text
Edit `SplashView.swift`, the Text view:
```swift
Text("Lyric Library")
    .font(.title)  // Change font size
    .foregroundColor(.white)  // Change color
```

### Adjust Logo Size
Edit `SplashView.swift`, the frame modifier:
```swift
.frame(maxWidth: 800)  // Increase from 600 for larger logo
.padding(.horizontal, 20)  // Adjust padding
```

## 🧪 Testing

1. **Build and run** the app
2. **Splash screen** should appear for 2 seconds
3. **Automatically transitions** to the main TabView
4. **Logo should be centered** with text below

## ⚠️ Troubleshooting

### Logo doesn't appear
- ✅ Check that `motley-crew-logo.png` is in the MotleyCrewLogo.imageset folder
- ✅ Verify the filename matches exactly in Contents.json
- ✅ Clean build folder (Cmd+Shift+K) and rebuild

### Wrong background color
- ✅ Verify hex values in SplashView.swift
- ✅ #1c3965 = RGB(28, 57, 101)

### Splash shows too long/short
- ✅ Adjust the `asyncAfter` deadline value in SplashView.swift

## 📱 Expected Result

When you launch the app, you should see:

```
┌─────────────────────────┐
│                         │
│    [MOTLEY CREW LOGO]   │
│                         │
│     Lyric Library       │
│                         │
│   (Dark Blue #1c3965)   │
│                         │
└─────────────────────────┘
```

After 2 seconds, it smoothly transitions to the main app with Library and Settings tabs.

## ✨ Next Steps

Once the logo is added:
1. Run the app to see the splash screen
2. Verify the logo displays correctly
3. Check that the transition to main app works smoothly
4. Adjust timing/sizing if needed using the customization options above

---

**Note**: The logo image you provided shows "MOTLEY CREW" text with a life preserver graphic. Make sure to use a high-resolution PNG (at least 1024x1024px) for best results on all devices.
