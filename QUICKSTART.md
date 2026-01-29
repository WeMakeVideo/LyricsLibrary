# Quick Start Guide - Lyrics Library App

## 🚀 Get Started in 3 Steps

### Step 1: Open in Xcode
```bash
cd LyricsLibrary
open LyricsLibrary.xcodeproj
```

### Step 2: Select Target Device
- Choose any iPhone or iPad simulator
- Or connect a physical device

### Step 3: Build & Run
- Press `Cmd + R`
- Or click the ▶️ Play button in Xcode

**That's it!** The app will launch with 120 songs ready to view.

---

## 📱 App Overview

### Two Main Tabs

#### 1️⃣ Library Tab
- **120 songs** listed alphabetically
- **Search bar** at the top
- **Tap any song** to view lyrics

#### 2️⃣ Settings Tab
- **Font Size Slider**: 80% - 200%
- **Keep Screen Awake**: Toggle on/off
- **Live Preview**: See changes instantly

---

## 🎯 Key Features Demo

### Adjust Text Size
1. Go to **Settings** tab
2. Move the **Font Size** slider
3. Return to **Library** and open any song
4. Lyrics display at your chosen size

### Keep Screen Awake
1. Go to **Settings** tab
2. Toggle **Keep Screen Awake** ON
3. Open any song in **Library**
4. Screen won't dim while viewing lyrics
5. Automatically turns off when you leave the song

### Search Songs
1. In **Library** tab, tap the search bar
2. Type song title, artist, or album name
3. Results filter instantly

---

## 📂 Project Files

### Swift Code (8 files)
```
LyricsApp.swift          - App entry point
ContentView.swift        - TabView root
Song.swift              - Data model
SongRepository.swift    - Data loading
AppKeys.swift           - Settings keys
LibraryView.swift       - Song list
SongDetailView.swift    - Lyrics display
SettingsView.swift      - Settings UI
```

### Data Files
```
songs.json              - 120 song metadata
Lyrics/*.txt            - 120 lyric files
```

---

## 🔧 Common Tasks

### Add a New Song

1. **Add to songs.json**:
```json
{
  "id": "121",
  "title": "Your Song Title",
  "lyricsFile": "your_song.txt",
  "artist": "Artist Name",
  "album": "Album Name"
}
```

2. **Create lyrics file**: `Resources/Lyrics/your_song.txt`

3. **Drag into Xcode**: Add to Lyrics folder

4. **Check Target Membership**: Ensure it's included

### Change Default Settings

Edit any view with @AppStorage:
```swift
@AppStorage(AppKeys.fontScale) private var fontScale: Double = 1.5  // 150%
@AppStorage(AppKeys.keepAwake) private var keepAwake: Bool = true
```

---

## 🎨 Customization

### Modify Font Scale Range
**File**: `SettingsView.swift`
```swift
Slider(value: $fontScale, in: 0.5...3.0, step: 0.1)
```

### Change Base Font Size
**File**: `SongDetailView.swift`
```swift
.font(.system(size: 18 * fontScale))  // Changed from 16
```

### Adjust Line Spacing
**File**: `SongDetailView.swift`
```swift
.lineSpacing(10 * fontScale)  // Changed from 8
```

---

## 🐛 Troubleshooting

### No songs appear
✅ Check Xcode console for errors  
✅ Verify `songs.json` is in bundle  
✅ Check Target Membership

### Lyrics don't load
✅ Verify .txt files are in `Lyrics/` folder  
✅ Check filenames match `songs.json`  
✅ Ensure Target Membership is checked

### Settings don't save
✅ Settings auto-save via UserDefaults  
✅ Try restarting the app  
✅ Reset simulator if needed

---

## 📊 Project Stats

- **Total Songs**: 120
- **Swift Files**: 8
- **Views**: 3 main views
- **Architecture**: MVVM + Repository
- **iOS Target**: 17.0+
- **Devices**: iPhone & iPad

---

## 🎓 Learning Points

This project demonstrates:
- ✅ SwiftUI TabView navigation
- ✅ @AppStorage for persistent settings
- ✅ Bundle resource loading
- ✅ JSON decoding
- ✅ MVVM architecture
- ✅ Repository pattern
- ✅ UIApplication idle timer control
- ✅ Dynamic font scaling
- ✅ Search functionality
- ✅ Universal iOS app (iPhone + iPad)

---

## 📖 Full Documentation

See **README.md** for complete documentation including:
- Detailed architecture notes
- Full API reference
- Advanced customization
- Troubleshooting guide

---

## ✨ Next Steps

1. **Run the app** and explore the 120 songs
2. **Try adjusting** font size in Settings
3. **Test keep-awake** feature with a song open
4. **Add your own songs** following the guide above
5. **Customize** colors, fonts, and UI to your liking

**Enjoy your offline lyrics library!** 🎵
