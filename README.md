# Lyrics Library - iOS App

A SwiftUI-based offline lyrics library app for iPhone and iPad with 120 songs, adjustable text size, and keep-screen-awake functionality.

## Features

✅ **Offline-First**: All 120 songs and lyrics are bundled in the app  
✅ **Adjustable Text Size**: Font scaling from 80% to 200% (0.8x - 2.0x)  
✅ **Keep Screen Awake**: Optional setting to prevent screen dimming while viewing lyrics  
✅ **Search Functionality**: Search songs by title, artist, or album  
✅ **Clean UI**: Modern SwiftUI interface with TabView navigation  
✅ **Persistent Settings**: Uses @AppStorage (UserDefaults) for settings  
✅ **Universal**: Supports both iPhone and iPad

## Tech Stack

- **Language**: Swift 5+
- **Framework**: SwiftUI
- **Minimum iOS**: iOS 17.0+
- **Architecture**: MVVM with Repository pattern
- **Data Storage**: Bundled JSON + text files
- **Settings**: @AppStorage (UserDefaults)

## Project Structure

```
LyricsLibrary/
├── LyricsLibrary.xcodeproj/
│   └── project.pbxproj
└── LyricsLibrary/
    ├── LyricsApp.swift              # App entry point
    ├── ContentView.swift            # TabView root
    ├── Models/
    │   └── Song.swift               # Song data model
    ├── Repository/
    │   └── SongRepository.swift     # Data loading logic
    ├── Views/
    │   ├── LibraryView.swift        # Song list with search
    │   ├── SongDetailView.swift     # Lyrics display with scaling
    │   └── SettingsView.swift       # App settings
    ├── Helpers/
    │   └── AppKeys.swift            # @AppStorage keys
    ├── Resources/
    │   ├── songs.json               # 120 song metadata
    │   └── Lyrics/                  # 120 .txt lyric files
    │       ├── amazing_grace.txt
    │       ├── abide_with_me.txt
    │       └── ... (118 more)
    └── Assets.xcassets/
        ├── AppIcon.appiconset/
        └── AccentColor.colorset/
```

## Setup Instructions

### 1. Open the Project in Xcode

```bash
cd LyricsLibrary
open LyricsLibrary.xcodeproj
```

### 2. Verify File References

The project is already configured, but verify these files are properly referenced:

1. **songs.json**: Should be in `Resources/` folder
2. **Lyrics folder**: Should be in `Resources/Lyrics/` with all 120 .txt files
3. Both should have "Target Membership" checked for LyricsLibrary target

### 3. Build and Run

1. Select a simulator or device (iPhone or iPad)
2. Press `Cmd + R` or click the Run button
3. The app will launch with the Library tab showing 120 songs

## How to Use

### Library Tab
- Browse all 120 songs in alphabetical order
- Use the search bar to find songs by title, artist, or album
- Tap any song to view its lyrics

### Song Detail View
- Scroll through lyrics
- Text size adjusts automatically based on Settings
- Keep-awake setting applies when enabled
- Text is selectable for copying

### Settings Tab
- **Font Size Slider**: Adjust from 80% to 200% (default: 100%)
- **Keep Screen Awake Toggle**: Prevents screen dimming while viewing lyrics
- **Preview Text**: See font size changes in real-time
- **Reset to Defaults**: Restore original settings

## Key Implementation Details

### Data Loading
```swift
// SongRepository loads songs from Bundle
let songs = SongRepository.shared.loadSongs()
let lyrics = SongRepository.shared.loadLyrics(for: song)
```

### Settings Persistence
```swift
@AppStorage(AppKeys.fontScale) private var fontScale: Double = 1.0
@AppStorage(AppKeys.keepAwake) private var keepAwake: Bool = false
```

### Keep Screen Awake
```swift
// Applied in SongDetailView
UIApplication.shared.isIdleTimerDisabled = keepAwake
// Automatically disabled when leaving the view
```

### Font Scaling
```swift
Text(lyrics)
    .font(.system(size: 16 * fontScale))
    .lineSpacing(8 * fontScale)
```

## Adding More Songs

To add additional songs:

1. **Add song metadata** to `Resources/songs.json`:
```json
{
  "id": "121",
  "title": "New Song Title",
  "lyricsFile": "new_song.txt",
  "artist": "Artist Name",
  "album": "Album Name"
}
```

2. **Create lyrics file** in `Resources/Lyrics/new_song.txt`:
```
New Song Title

Verse 1
First verse lyrics here...

Chorus
Chorus lyrics here...
```

3. **Add to Xcode**: Drag the new .txt file into the Lyrics folder in Xcode
4. **Verify Target Membership**: Ensure it's checked for LyricsLibrary target

## Customization

### Change Default Font Scale
Edit `AppKeys.swift` or modify the default in any view:
```swift
@AppStorage(AppKeys.fontScale) private var fontScale: Double = 1.2 // 120%
```

### Change Font Scale Range
Edit `SettingsView.swift`:
```swift
Slider(value: $fontScale, in: 0.5...3.0, step: 0.1) // 50% to 300%
```

### Modify UI Colors
Use Assets.xcassets to customize:
- AccentColor: Primary app color
- Add custom colors as needed

## Architecture Notes

### MVVM Pattern
- **Models**: `Song.swift` - data structures
- **Views**: SwiftUI views for UI
- **Repository**: `SongRepository` - data access layer

### Offline-First Design
- No network calls
- All data bundled in app
- Fast, reliable access
- Works without internet

### Settings Management
- Centralized keys in `AppKeys.swift`
- @AppStorage for automatic persistence
- Immediate UI updates via SwiftUI bindings

## Requirements

- **Xcode**: 15.0 or later
- **iOS Deployment Target**: 17.0+
- **Devices**: iPhone and iPad (Universal)
- **Swift**: 5.0+

## Troubleshooting

### Songs not loading
- Check that `songs.json` is in the app bundle
- Verify Target Membership is checked
- Check console for error messages

### Lyrics not displaying
- Ensure .txt files are in `Resources/Lyrics/` folder
- Verify filenames match those in `songs.json`
- Check Target Membership for all lyric files

### Settings not persisting
- Settings use UserDefaults automatically
- Check that AppKeys strings match
- Try resetting simulator/device

## License

This is a demonstration project. Actual song lyrics should respect copyright laws.

## Credits

Built with SwiftUI for iOS 17+
Architecture: MVVM with Repository pattern
120 hymns and worship songs included
