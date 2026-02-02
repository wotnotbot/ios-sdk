# WotNot iOS Sample App

This is a sample iOS app demonstrating how to integrate the WotNot SDK using Swift Package Manager.

## Setup Instructions

### 1. Add Swift Package Dependency

1. Open the project in Xcode: `ChatbotSDK.xcodeproj`
2. In Xcode, go to **File → Add Packages...**
3. Enter the package URL: `https://github.com/wotnotbot/ios-sdk`
4. Select **Up to Next Major Version** and set the version as needed
5. Click **Add Package**

### 2. Configure Info.plist

Add the following to your `Info.plist`:

```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>
```

### 3. Run the App

1. Build and run the app in Xcode
2. Enter your credentials:
   - Account ID
   - Bot ID
   - Account Key
   - Visitor Key (default value is pre-filled: `f1080d16590d4501a4f0b832315b7f0c`)

3. Tap **Initialize SDK**

4. After successful initialization, a circular chat button will appear at the bottom right

5. Tap the chat button to open the conversation list

## Features

- ✅ Input fields for all required SDK credentials
- ✅ Default visitor key pre-filled
- ✅ Initialize button to start the SDK
- ✅ Circular floating widget at bottom right (appears after successful initialization)
- ✅ Opens conversation list when tapped
- ✅ Status indicators showing SDK initialization and validation status

## Project Structure

```
ChatbotSDK/
├── ChatbotSDK/
│   ├── ChatbotSDKApp.swift      # Main app entry point
│   ├── ContentView.swift         # Main view with initialization flow
│   └── SDKInitializationView.swift  # Credential input and SDK initialization
└── ChatbotSDK.xcodeproj/
```

## Notes

- The SDK must be initialized before the floating widget appears
- The floating widget is only visible after successful SDK initialization
- All fields are required for initialization
- The app uses SwiftUI for the user interface

