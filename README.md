# PinkofHealth 💊

Compassionate medication and care routine management for your family.

## Getting Started

```bash
cd pinkofhealth
flutter pub get
flutter run
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── theme/
│   └── app_theme.dart           # Brand colors, typography, component themes
├── models/
│   ├── user.dart                # User model + dummy data
│   ├── medicine.dart            # Medicine model + dummy data
│   └── routine.dart             # RoutineTask, FamilyMember + dummy data
├── screens/
│   ├── splash_screen.dart       # Animated logo splash
│   ├── login_screen.dart        # Sign in / Join with phone option
│   ├── home_screen.dart         # Dashboard (Asha's view)
│   ├── routine_screen.dart      # Timeline: My Schedule + Dad's Day
│   ├── routine_schedule_screen.dart  # Detailed journal with mark done
│   ├── alarm_screen.dart        # Senior Mode fullscreen reminder
│   ├── add_task_screen.dart     # Form to add prescription/task
│   ├── activities_screen.dart   # Grid: Prescriptions, Pharmacist, etc.
│   ├── family_screen.dart       # Family Circle + Care Log
│   └── settings_screen.dart    # Senior Mode toggle + preferences
├── widgets/
│   ├── bottom_nav.dart          # Custom bottom nav with + FAB
│   ├── medication_card.dart     # Reusable medication card with actions
│   ├── progress_card.dart       # Circular + linear progress cards
│   └── family_avatar.dart      # Family member avatar + add button
└── services/
    ├── auth_service.dart        # Firebase Auth stub
    └── firestore_service.dart   # Firestore stub
```

## Color Palette

| Token | Hex | Usage |
|-------|-----|-------|
| Primary | `#FF3D6E` | Buttons, accents, highlights |
| Primary Light | `#FF6B8A` | Gradients, hover states |
| Background | `#FFF0F3` | App scaffold |
| Card | `#FFFFFF` | Cards, inputs |
| Pink Soft | `#FFE4EC` | Icon backgrounds, banners |
| Pink Medium | `#FFB3C6` | Avatars, borders |
| Success | `#10B981` | "Taken" states |

## Navigation Flow

```
Splash → Login → Home
                  ├── Routine Tab → Routine Schedule → Alarm Screen
                  ├── + FAB → Add Task
                  ├── Family Tab → Family Circle
                  └── Settings Tab → Settings
```

## Firebase Integration (Next Steps)

1. Add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
2. Uncomment Firebase deps in `pubspec.yaml`
3. Replace stubs in `services/auth_service.dart` and `services/firestore_service.dart`
4. Add `Firebase.initializeApp()` in `main.dart`

## Fonts

The app references `Poppins` font family. To use it:
1. Download from [Google Fonts](https://fonts.google.com/specimen/Poppins)
2. Add to `assets/fonts/`
3. Uncomment the fonts section in `pubspec.yaml`
