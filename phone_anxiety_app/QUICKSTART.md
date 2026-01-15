# Phone Calm - Quick Start Guide

## 🚀 Get Running in 3 Steps

### 1. Install Dependencies
```bash
cd phone_anxiety_app
flutter pub get
```

### 2. Run the App
```bash
# Connect your device or start an emulator
flutter run
```

### 3. Build for Production
```bash
# Android APK
flutter build apk --release

# iOS (requires Mac + Xcode)
flutter build ios --release
```

---

## 📁 Project Overview

```
Key Files:
├── lib/main.dart              → App entry point
├── lib/screens/
│   ├── home_screen.dart       → Main dashboard
│   ├── breathing_screen.dart  → Breathing exercises
│   ├── practice_call_screen.dart → Call simulation
│   ├── scripts_screen.dart    → Script library
│   ├── progress_screen.dart   → Progress tracking
│   └── settings_screen.dart   → Settings
├── lib/providers/             → State management
├── lib/models/                → Data models
├── lib/services/              → Business logic
└── pubspec.yaml               → Dependencies
```

---

## 🎯 Main Features

### 1️⃣ Breathing Exercises
- **Location**: Home → "Breathing Exercise" card
- **What it does**: Guides you through calming breathing patterns
- **Pre-built options**:
  - 4-7-8 Breathing (most popular)
  - Box Breathing (Navy SEAL technique)
  - Quick Calm (2 minutes)
  - Deep Relaxation (longer)

### 2️⃣ Practice Calls
- **Location**: Home → "Practice Call" card
- **What it does**: Simulates realistic phone conversations
- **Scenarios**:
  - Restaurant Order
  - Doctor Appointment
  - Customer Service
  - Salon Appointment
- **Features**:
  - AI conversation partner
  - Suggested responses
  - Before/after anxiety tracking
  - Confidence ratings

### 3️⃣ Call Scripts
- **Location**: Bottom Nav → "Scripts"
- **What it does**: Provides templates for common call scenarios
- **6 pre-built scripts** included
- **Create custom scripts** with the "+" button
- **Usage tracking** to see what works best

### 4️⃣ Progress Tracking
- **Location**: Bottom Nav → "Progress"
- **Tabs**:
  - Overview: Stats, streaks, recent activity
  - Logs: All anxiety logs with notes
  - Achievements: Unlockable badges
- **Log anxiety** with the "+" FAB button
- **Streak system** encourages daily practice

### 5️⃣ Settings
- **Location**: Bottom Nav → "Settings"
- **Options**:
  - Dark mode toggle
  - Voice commands (accessibility)
  - Text size adjustment
  - High contrast mode
  - Notifications
  - Privacy & data management

---

## 🔧 Common Tasks

### Add a New Breathing Exercise
1. Open `lib/models/breathing_exercise.dart`
2. Add to `getDefaultExercises()`:
```dart
BreathingExercise(
  id: '5',
  name: 'Your Exercise',
  description: 'What it does',
  inhaleSeconds: 4,
  holdSeconds: 4,
  exhaleSeconds: 6,
  cycles: 5,
),
```

### Customize the Theme
1. Open `lib/constants/app_theme.dart`
2. Modify color constants:
```dart
static const Color primaryCalm = Color(0xFF6B9BD1);
static const Color secondaryCalm = Color(0xFF95C7B7);
```

### Add a New Call Scenario
1. Open `lib/services/ai_conversation_service.dart`
2. Add scenario to conversation logic
3. Add scenario option in `lib/screens/practice_call_screen.dart`

---

## 📊 Data Storage

All data is stored **locally** using Hive:

| Box Name | Contents |
|----------|----------|
| `user_data` | Settings, streaks, preferences |
| `anxiety_logs` | All anxiety log entries |
| `practice_sessions` | Practice call history |
| `call_scripts` | User & default scripts |
| `achievements` | Badge progress |

**Location**: Device storage (never leaves device)

**Clear data**: Settings → "Clear All Data"

---

## 🐛 Troubleshooting

### App won't build
```bash
flutter clean
flutter pub get
flutter run
```

### Hot reload not working
```bash
# Stop the app (Ctrl+C)
flutter run --no-fast-start
```

### Permission errors (Android)
- Check `AndroidManifest.xml` has required permissions
- Grant permissions in device settings

### Voice commands not working
- Grant microphone permission
- Enable in Settings → Voice Commands
- Test with: "Go home", "Start breathing", "Practice call"

---

## 📱 Platform Requirements

### Android
- Minimum SDK: 21 (Android 5.0)
- Target SDK: 33 (Android 13)
- Permissions: Microphone (optional), Phone State (optional)

### iOS
- Minimum: iOS 12.0
- Permissions: Microphone (optional)
- Info.plist configured with usage descriptions

---

## 🎨 UI Components

### Widgets Used
- **Material Design 3**: Modern Flutter widgets
- **Bottom Navigation**: Main navigation pattern
- **Cards**: Content organization
- **Dialogs**: Forms and confirmations
- **Chips**: Filters and categories
- **FloatingActionButton**: Primary actions
- **Animations**: Breathing circle, page transitions

### Fonts
- **Poppins**: Primary font family (requires font files in assets)
- Fallback: System default

---

## 🚀 Deployment Checklist

### Before Release
- [ ] Test on real devices (Android & iOS)
- [ ] Update version in `pubspec.yaml`
- [ ] Review all permissions
- [ ] Test dark mode
- [ ] Test voice commands
- [ ] Verify data persistence
- [ ] Check accessibility features
- [ ] Review privacy policy

### Android Release
```bash
flutter build appbundle --release
# Upload to Google Play Console
```

### iOS Release
```bash
flutter build ios --release
# Open Xcode → Archive → Upload to App Store
```

---

## 📞 Quick Reference: Voice Commands

| Command | Action |
|---------|--------|
| "Go home" | Navigate to home screen |
| "Start breathing" | Open breathing exercises |
| "Practice call" | Open call simulation |
| "View scripts" | Open scripts library |
| "Log anxiety" | Open anxiety logging |
| "Dark mode" | Toggle theme |

---

## 🎯 User Flow Examples

### Example 1: First-time user
1. Launch app
2. See welcome screen with name prompt
3. Explore home screen features
4. Try a breathing exercise
5. Create first anxiety log
6. Start streak!

### Example 2: Before making a real call
1. Open app
2. Log pre-call anxiety (e.g., 7/10)
3. Do a breathing exercise (4-7-8)
4. Review relevant script (e.g., Doctor Appointment)
5. Practice the scenario in simulation
6. Feel more confident for real call!

### Example 3: Daily practice routine
1. Morning: Do breathing exercise
2. Afternoon: Practice one scenario
3. Evening: Log anxiety level
4. **Result**: Maintain streak, unlock achievements

---

## 💡 Tips for Best Results

1. **Practice daily** to build confidence
2. **Log anxiety regularly** to track trends
3. **Use scripts before real calls** for reference
4. **Start with easy scenarios** (ordering food)
5. **Gradually increase difficulty** (medical, work calls)
6. **Celebrate small wins** via achievements
7. **Be patient** - progress takes time!

---

## 📚 Learn More

- [Flutter Documentation](https://flutter.dev/docs)
- [Provider Package](https://pub.dev/packages/provider)
- [Hive Database](https://docs.hivedb.dev/)
- [Material Design 3](https://m3.material.io/)

---

**Ready to help users overcome phone anxiety! 🎉**
