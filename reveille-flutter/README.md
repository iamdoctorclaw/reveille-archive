# REVEILLE 🎺 (Flutter)

**The Alarm That Judges You** — Cross-platform for iOS & Android

A CARROT Weather-style alarm clock that roasts you for hitting snooze and celebrates when you actually get up.

## Setup Instructions

### 1. Prerequisites

- Flutter SDK (3.2.0 or later)
- Xcode (for iOS)
- Android Studio (for Android)

### 2. Create Flutter Project

```bash
flutter create reveille --org com.yourname --platforms ios,android
cd reveille
```

### 3. Copy Source Files

Copy all files from this repo's `lib/` directory into your project's `lib/` folder, replacing the default files.

### 4. Update pubspec.yaml

Replace your `pubspec.yaml` with the one from this repo, or merge the dependencies.

### 5. Generate Hive Adapters

```bash
flutter pub get
flutter pub run build_runner build
```

This generates the `.g.dart` files for Hive models.

### 6. iOS Setup

In `ios/Runner/Info.plist`, add:

```xml
<!-- Notifications -->
<key>UIBackgroundModes</key>
<array>
    <string>fetch</string>
    <string>remote-notification</string>
</array>

<!-- Critical alerts (optional) -->
<key>NSUserNotificationAlertStyle</key>
<string>alert</string>
```

### 7. Android Setup

In `android/app/src/main/AndroidManifest.xml`, add inside `<manifest>`:

```xml
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
<uses-permission android:name="android.permission.VIBRATE"/>
<uses-permission android:name="android.permission.WAKE_LOCK"/>
<uses-permission android:name="android.permission.USE_FULL_SCREEN_INTENT"/>
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
<uses-permission android:name="android.permission.USE_EXACT_ALARM"/>
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
<uses-permission android:name="android.permission.ACTIVITY_RECOGNITION"/>
```

Add inside `<application>`:

```xml
<receiver android:exported="false" android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationReceiver" />
<receiver android:exported="false" android:name="com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver">
    <intent-filter>
        <action android:name="android.intent.action.BOOT_COMPLETED"/>
        <action android:name="android.intent.action.MY_PACKAGE_REPLACED"/>
    </intent-filter>
</receiver>
```

### 8. Add Alarm Sounds

Create `assets/sounds/` directory and add alarm sound files:
- `sergeant_default.mp3` (or .wav)

### 9. Run

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                  # App entry point
├── models/
│   ├── alarm.dart             # Alarm model + Hive adapter
│   └── user_stats.dart        # Stats & achievements
├── views/
│   ├── home_view.dart         # Main navigation
│   ├── alarms_list_view.dart  # Alarm list
│   ├── add_alarm_view.dart    # Create/edit alarm
│   ├── alarm_ringing_view.dart # Full-screen alarm
│   ├── stats_view.dart        # Statistics
│   ├── settings_view.dart     # Settings
│   └── challenges/
│       └── challenge_view.dart # All challenge types
├── services/
│   ├── alarm_service.dart     # Alarm state management
│   ├── notification_service.dart # Local notifications
│   ├── stats_service.dart     # Stats management
│   └── quip_engine.dart       # Quip selection
├── content/
│   └── quips.dart             # All personality content
└── widgets/                   # (reusable widgets)
```

## Features

- ✅ Cross-platform (iOS + Android)
- ✅ Alarm scheduling with repeating days
- ✅ Snooze tracking with escalating roasts
- ✅ Wake-up challenges (Math, Shake, Memory, Walk)
- ✅ Discipline score and stats
- ✅ Achievement system
- ✅ Personality slider (Gentle → Unhinged)
- ✅ Dark theme

## Dependencies

- **provider** — State management
- **hive_flutter** — Local storage
- **flutter_local_notifications** — Alarm notifications
- **sensors_plus** — Shake detection
- **pedometer** — Step counting
- **shared_preferences** — Settings

## TODO

- [ ] Complete pedometer integration for walk challenge
- [ ] Add alarm sounds
- [ ] In-app purchases (StoreKit / Play Billing)
- [ ] Widget support
- [ ] Apple Watch / WearOS companion

## Expanding Content

Edit `lib/content/quips.dart` to add more personality:

```dart
static const wakeUpSuccess = [
  "Your new quip here",
  // ...
];
```

Keep quips:
- Short (1-2 sentences)
- Punchy (roast behavior, not the person)
- Varied (mix gentle and savage)

---

Built with 🧡 and tough love.
