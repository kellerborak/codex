# Phone Calm - Phone Anxiety Management App

A cross-platform mobile application built with Flutter to help people manage phone anxiety and build confidence in making and receiving phone calls.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green.svg)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)

## 📱 Features

### 🌬️ Breathing Exercises
- **Pre-built exercises**: 4-7-8 breathing, Box breathing, Quick calm, and Deep relaxation
- **Guided animations**: Visual breathing circle with timing indicators
- **Customizable cycles**: Adjust the number of repetitions
- **Real-time guidance**: Step-by-step instructions (Inhale, Hold, Exhale)

### 📞 Call Simulation Mode
- **AI-powered conversations**: Practice realistic phone scenarios
- **Multiple scenarios**: Restaurant orders, doctor appointments, customer service, salon bookings
- **Before/after anxiety tracking**: Measure your anxiety reduction
- **Confidence ratings**: Rate how confident you felt (1-5 stars)
- **Suggested responses**: Get helpful prompts during practice calls

### 📝 Customizable Call Scripts
- **Pre-built templates**: 6 common scenarios included out of the box
- **Custom scripts**: Create your own templates for specific situations
- **Categorized organization**: Easy to find the right script
- **Usage tracking**: See which scripts you use most often
- **Step-by-step guidance**: Numbered conversation flow

### 📊 Progress Tracking
- **Anxiety logs**: Record your anxiety levels (1-10 scale)
- **Practice history**: Track all your practice sessions
- **Streak system**: Build daily consistency
- **Achievements & badges**: Unlock rewards for milestones
- **Statistics dashboard**: View your average anxiety levels and trends
- **Timeline view**: See your progress over time

### 🎨 User-Friendly Interface
- **Soothing theme**: Calming blue and green color palette
- **Dark mode**: Full support for dark theme
- **Material Design 3**: Modern, intuitive UI
- **Smooth animations**: Polished user experience
- **Bottom navigation**: Easy access to all features

### ♿ Accessibility Features
- **Voice commands**: Control the app hands-free (optional)
- **Text-to-speech**: Have content read aloud
- **Adjustable text size**: 4 size options from small to extra large
- **High contrast mode**: Improved readability
- **Screen reader support**: Full compatibility with assistive technologies

### 🔒 Privacy-Focused Design
- **Local storage only**: All data stays on your device
- **No cloud sync**: Your information never leaves your phone
- **No analytics**: We don't track your usage
- **No ads**: Completely ad-free experience
- **Data deletion**: Clear all data with one tap

## 🏗️ Project Structure

```
phone_anxiety_app/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── constants/
│   │   └── app_theme.dart                 # Theme definitions
│   ├── models/
│   │   ├── anxiety_log.dart               # Anxiety log data model
│   │   ├── call_script.dart               # Call script data model
│   │   ├── practice_session.dart          # Practice session model
│   │   ├── achievement.dart               # Achievement/badge model
│   │   └── breathing_exercise.dart        # Breathing exercise model
│   ├── providers/
│   │   ├── theme_provider.dart            # Theme state management
│   │   ├── user_data_provider.dart        # User settings & preferences
│   │   ├── progress_provider.dart         # Progress tracking
│   │   ├── script_provider.dart           # Script management
│   │   └── accessibility_provider.dart    # Voice & accessibility
│   ├── screens/
│   │   ├── home_screen.dart               # Main dashboard
│   │   ├── breathing_screen.dart          # Breathing exercises
│   │   ├── practice_call_screen.dart      # Call simulation
│   │   ├── scripts_screen.dart            # Script library
│   │   ├── progress_screen.dart           # Progress tracking
│   │   └── settings_screen.dart           # App settings
│   ├── widgets/
│   │   ├── log_anxiety_dialog.dart        # Anxiety logging dialog
│   │   ├── script_detail_dialog.dart      # Script viewer
│   │   └── create_script_dialog.dart      # Script creator
│   ├── services/
│   │   ├── storage_service.dart           # Local data persistence
│   │   ├── notification_service.dart      # Notifications (optional)
│   │   └── ai_conversation_service.dart   # AI conversation engine
│   └── utils/
├── android/                                # Android-specific files
├── ios/                                    # iOS-specific files
├── assets/                                 # Images, fonts, animations
└── pubspec.yaml                            # Dependencies
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (2.17 or higher)
- Android Studio / Xcode (for mobile development)
- A physical device or emulator/simulator

### Installation

1. **Clone the repository** (or copy the project folder)
   ```bash
   cd phone_anxiety_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Check your Flutter installation**
   ```bash
   flutter doctor
   ```

4. **Run the app**

   For Android:
   ```bash
   flutter run
   ```

   For iOS:
   ```bash
   flutter run
   ```

   For a specific device:
   ```bash
   flutter devices  # List available devices
   flutter run -d <device-id>
   ```

## 📦 Key Dependencies

```yaml
dependencies:
  # State Management
  provider: ^6.1.1

  # Local Storage (Privacy-focused)
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  path_provider: ^2.1.1

  # Voice & Accessibility
  speech_to_text: ^6.5.1
  flutter_tts: ^3.8.5

  # UI & Animations
  animations: ^2.0.8
  flutter_animate: ^4.3.0
  lottie: ^2.7.0
  font_awesome_flutter: ^10.6.0

  # Utilities
  intl: ^0.18.1
  uuid: ^4.2.2
  permission_handler: ^11.1.0
```

## 🧪 Testing

### Unit Tests
```bash
flutter test
```

### Integration Tests
```bash
flutter test integration_test
```

### Run on a specific device
```bash
flutter run --release  # For performance testing
```

## 🔨 Building for Production

### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Google Play)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS App
```bash
flutter build ios --release
```
Then open `ios/Runner.xcworkspace` in Xcode to archive and upload to App Store.

## 📱 Platform-Specific Setup

### Android

1. Update `android/app/build.gradle`:
   ```gradle
   android {
       compileSdkVersion 33

       defaultConfig {
           applicationId "com.phonecalm.app"
           minSdkVersion 21
           targetSdkVersion 33
           versionCode 1
           versionName "1.0.0"
       }
   }
   ```

2. Permissions are already configured in `AndroidManifest.xml`

### iOS

1. Open `ios/Runner.xcworkspace` in Xcode
2. Set your development team
3. Update bundle identifier
4. Permissions are configured in `Info.plist`

## 🎯 How to Use

### For Users

1. **First Launch**
   - Grant microphone permission (optional, for voice commands)
   - Set your name in Settings
   - Explore the home screen features

2. **Before Making a Call**
   - Start a breathing exercise to calm down
   - Review a relevant call script
   - Practice the scenario in simulation mode

3. **During Practice**
   - Rate your anxiety before starting
   - Follow the AI conversation
   - Use suggested responses or type your own
   - Rate your confidence and anxiety after

4. **Track Your Progress**
   - Log anxiety levels regularly
   - Complete daily exercises to build streaks
   - Unlock achievements
   - Review your improvement over time

### For Developers

#### Adding a New Breathing Exercise

Edit `lib/models/breathing_exercise.dart`:

```dart
BreathingExercise(
  id: '5',
  name: 'Your Exercise Name',
  description: 'Description here',
  inhaleSeconds: 4,
  holdSeconds: 4,
  exhaleSeconds: 6,
  cycles: 5,
),
```

#### Adding a New Call Script

Scripts are automatically loaded from `ScriptProvider._getDefaultScripts()` or created by users.

#### Customizing the Theme

Edit `lib/constants/app_theme.dart` to change colors and styles.

## 🔐 Privacy & Data

All user data is stored locally using **Hive**, a fast, lightweight NoSQL database:

- **Anxiety logs**: `anxiety_logs` box
- **Practice sessions**: `practice_sessions` box
- **Call scripts**: `call_scripts` box
- **User settings**: `user_data` box
- **Achievements**: `achievements` box

No data ever leaves the device. Users can clear all data from Settings.

## 🎨 Design Principles

1. **Calming Colors**: Soft blues and greens to reduce anxiety
2. **Simple Navigation**: Bottom navigation for easy access
3. **Clear Typography**: Readable Poppins font family
4. **Immediate Feedback**: Snackbars and animations confirm actions
5. **Progressive Disclosure**: Show information when needed
6. **Positive Reinforcement**: Achievements and streaks for motivation

## 🐛 Troubleshooting

### "Permission denied" errors
- Run `flutter pub get` again
- Check that all permissions are granted on your device

### Voice commands not working
- Enable microphone permission in device settings
- Toggle voice commands on in app Settings

### Build failures
```bash
flutter clean
flutter pub get
flutter build <platform>
```

### Hive errors
```bash
# Clear app data and rebuild
flutter clean
rm -rf build/
flutter pub get
```

## 📄 Code Logic Explanation

### State Management (Provider Pattern)

The app uses the Provider package for state management:

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => ThemeProvider()),
    ChangeNotifierProvider(create: (_) => UserDataProvider()),
    ChangeNotifierProvider(create: (_) => ProgressProvider()),
    ChangeNotifierProvider(create: (_) => ScriptProvider()),
    ChangeNotifierProvider(create: (_) => AccessibilityProvider()),
  ],
  child: MaterialApp(...),
)
```

Each provider manages a specific domain:
- **ThemeProvider**: Light/dark mode toggle
- **UserDataProvider**: User preferences, streaks
- **ProgressProvider**: Logs, sessions, achievements
- **ScriptProvider**: Call script management
- **AccessibilityProvider**: Voice commands, TTS

### Local Storage (Hive)

Data persistence without external servers:

```dart
// Initialize Hive
await Hive.initFlutter();
Box userBox = await Hive.openBox('user_data');

// Save data
await userBox.put('current_streak', 5);

// Read data
int streak = userBox.get('current_streak', defaultValue: 0);
```

### AI Conversation Simulation

The `AIConversationService` generates contextual responses:

```dart
Future<String> generateResponse(
  String scenario,
  String userInput,
  List<ConversationTurn> conversationHistory,
) async {
  // Simulates AI responses based on scenario
  // In production, this could call a real AI API
  return _getContextualResponse(scenario, userInput, history);
}
```

### Breathing Exercise Animation

Uses `AnimationController` for smooth breathing visualization:

```dart
AnimationController _controller = AnimationController(
  vsync: this,
  duration: Duration(seconds: inhaleSeconds),
);

// Expand during inhale
_controller.repeat();

// Hold (pause)
_controller.stop();

// Contract during exhale
_controller.repeat(reverse: true);
```

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📜 License

This project is licensed under the MIT License.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Provider package for simple state management
- Hive for fast local storage
- Font Awesome for beautiful icons

## 📞 Support

If you have phone anxiety, remember:
- It's okay to take breaks during calls
- Practice makes perfect
- Progress, not perfection
- You're not alone in this journey

---

**Built with ❤️ to help people overcome phone anxiety**
