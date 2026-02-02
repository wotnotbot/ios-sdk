# WotNot Android Sample App

This is a sample Android app demonstrating how to integrate the WotNot SDK using the published Maven package.

## Setup Instructions

### 1. Prerequisites

- Android Studio
- JDK 8 or higher
- Android SDK (API 21+)

### 2. Open the Project

1. Open Android Studio
2. Select **Open an Existing Project**
3. Navigate to the `Sample APP/Android` folder
4. Click **OK**

### 3. SDK Dependency

The app uses the published SDK version:
```gradle
implementation 'io.wotnot.android:chatbotsdk:1.0.1'
```

This is already configured in `app/build.gradle`.

### 4. Sync and Build

1. Android Studio will prompt you to sync Gradle files - click **Sync Now**
2. Wait for the sync to complete
3. Build the project: **Build → Make Project**

### 5. Run the App

1. Connect an Android device or start an emulator
2. Click **Run** (or press Shift+F10)
3. Enter your credentials:
   - Account ID
   - Bot ID
   - Account Key
   - Visitor Key (default value is pre-filled)

4. Tap **Initialize SDK**

5. After successful initialization, a circular floating action button will appear at the bottom right

6. Tap the floating button to open the conversation list

## Features

- Input fields for all required SDK credentials
- Default visitor key pre-filled: `f1080d16590d4501a4f0b832315b7f0c`
- Initialize button to start the SDK
- Circular floating widget at bottom right (appears after successful initialization)
- Opens conversation list when tapped
- Status message showing initialization result

## Project Structure

```
Sample APP/Android/
├── app/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/wotnot/sample/
│   │       │   └── MainActivity.kt
│   │       ├── res/
│   │       │   ├── layout/
│   │       │   │   └── activity_main.xml
│   │       │   └── values/
│   │       └── AndroidManifest.xml
│   └── build.gradle
├── build.gradle
├── settings.gradle
└── gradle/
```

## Notes

- The SDK must be initialized before the floating widget appears
- The floating widget is only visible after successful SDK initialization
- All fields are required for initialization
- The app uses Material Design 3 components


