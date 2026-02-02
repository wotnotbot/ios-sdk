# WotNot Sample Apps

This folder contains sample applications demonstrating how to integrate the WotNot SDK for both Android and iOS platforms.

## Structure

```
Sample APP/
├── Android/          # Android sample app using published SDK
├── IOS/              # iOS sample app using Swift Package Manager
└── README.md         # This file
```

## Features

Both sample apps include:

- ✅ Input fields for SDK credentials:
  - Account ID
  - Bot ID
  - Account Key
  - Visitor Key (with default value pre-filled)

- ✅ Initialize SDK button

- ✅ Circular floating widget at bottom right
  - Appears only after successful SDK initialization
  - Opens conversation list when tapped

## Quick Start

### Android

1. Open `Android/` folder in Android Studio
2. Sync Gradle files
3. Run the app
4. Enter credentials and tap "Initialize SDK"
5. Tap the floating button to open chat

See [Android/README.md](Android/README.md) for detailed instructions.

### iOS

1. Open Xcode
2. Create a new project or open existing
3. Add Swift Package: `https://github.com/wotnotbot/ios-sdk`
4. Copy the Swift files from `IOS/WotNotSampleApp/`
5. Run the app
6. Enter credentials and tap "Initialize SDK"
7. Tap the floating button to open chat

See [IOS/README.md](IOS/README.md) for detailed instructions.

## SDK Versions

- **Android**: `io.wotnot.android:chatbotsdk:1.0.1` (Maven Central)
- **iOS**: Latest from `https://github.com/wotnotbot/ios-sdk` (Swift Package Manager)

## Notes

- Default visitor key: `f1080d16590d4501a4f0b832315b7f0c`
- The floating widget only appears after successful SDK initialization
- All credential fields are required for initialization


