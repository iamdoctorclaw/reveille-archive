# REVEILLE 🎺

**The Alarm That Judges You**

A CARROT Weather-style alarm clock that roasts you for hitting snooze and celebrates when you actually get up.

## Features

- **Snarky AI Personality** — The Sergeant motivates you with tough love
- **Wake-Up Challenges** — Math problems, shake detection, memory games, and walking
- **Discipline Score** — Track your wake-up performance over time
- **Achievements** — Unlock badges for good (and bad) wake-up habits
- **Personality Slider** — From Gentle to Unhinged, customize the snark level

## Project Structure

```
Reveille/
├── App/
│   ├── RevelleApp.swift       # App entry point
│   └── ShakeDetection.swift   # UIWindow extension for shake gesture
├── Models/
│   ├── Alarm.swift            # Alarm data model (SwiftData)
│   └── UserStats.swift        # Stats & achievements (SwiftData)
├── Views/
│   ├── ContentView.swift      # Main tab view
│   ├── AlarmsListView.swift   # Alarm list
│   ├── AddAlarmView.swift     # Create/edit alarm
│   ├── AlarmRingingView.swift # Full-screen alarm UI
│   ├── StatsView.swift        # Statistics dashboard
│   ├── SettingsView.swift     # App settings
│   └── Challenges/
│       └── ChallengeView.swift # All challenge types
├── Services/
│   ├── AlarmManager.swift     # Alarm lifecycle management
│   ├── NotificationService.swift # Local notifications
│   └── QuipEngine.swift       # Context-aware quip selection
├── Content/
│   └── Quips.swift            # All personality content
└── Resources/
    └── (audio files, assets)
```

## Setup Instructions

### 1. Create Xcode Project

1. Open Xcode
2. File → New → Project
3. Select **iOS App**
4. Product Name: `Reveille`
5. Organization Identifier: Your identifier (e.g., `com.yourname`)
6. Interface: **SwiftUI**
7. Storage: **SwiftData**
8. Check **Include Tests** if desired

### 2. Import Source Files

1. Delete the auto-generated `ContentView.swift`
2. Drag all files from this repo into the Xcode project
3. Ensure "Copy items if needed" is checked
4. Add to target: Reveille

### 3. Configure Capabilities

In Xcode, select your target → Signing & Capabilities → Add:

- **Background Modes** → Enable "Background fetch" and "Remote notifications"
- **Push Notifications** (for critical alerts)

### 4. Info.plist Additions

Add these keys to your Info.plist:

```xml
<!-- Critical alerts permission description -->
<key>NSCriticalAlertUsageDescription</key>
<string>REVEILLE needs critical alerts to wake you up even in Do Not Disturb mode.</string>

<!-- Motion usage for walk challenge -->
<key>NSMotionUsageDescription</key>
<string>REVEILLE uses motion to count your steps for the walk challenge.</string>
```

### 5. Add Audio Files

Add alarm sounds to Resources folder:
- `sergeant_default.wav` — Default alarm sound
- Add any additional sounds

### 6. Build & Run

1. Select your target device or simulator
2. Build (⌘B)
3. Run (⌘R)

## Monetization (TODO)

### In-App Purchases to Configure

1. **Premium Unlock** — $4.99 one-time
   - Unlimited alarms
   - All personalities
   - All challenges
   - Ad-free

2. **Premium+ Subscription** — $9.99/year
   - Quarterly content packs
   - Custom sounds
   - Apple Watch app
   - Widgets

## Content Expansion

The `Quips.swift` file contains all personality content. To add more:

1. Add new quips to the appropriate arrays
2. Keep them short (1-2 sentences max)
3. Punch up, not down — roast behavior, not the person
4. Vary energy — some gentle, some savage
5. Test with users for calibration

## Roadmap

### MVP (Current)
- [x] Basic alarm functionality
- [x] Snooze tracking
- [x] Math challenge
- [x] Shake challenge
- [x] Memory challenge
- [x] Walk challenge (needs CoreMotion)
- [x] Stats tracking
- [x] Achievement system
- [x] Personality slider
- [ ] In-app purchases
- [ ] Audio assets

### v1.1
- [ ] Additional personalities (Mom, Teacher, etc.)
- [ ] Apple Watch app
- [ ] Widgets

### v1.2
- [ ] Android port
- [ ] Cloud sync
- [ ] Social features (challenge friends)

## Credits

Inspired by CARROT Weather by Brian Mueller.

Built with 🧡 and tough love.
