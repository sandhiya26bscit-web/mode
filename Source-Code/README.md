# Source-Code/ — Rentora - Legal Awareness

Offline-first Flutter application for tenant rights and rental legal awareness.

## Run & Verify

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter build apk --release
```

## Structure

- `lib/models/` — Topic, quiz, quick-reference, and checklist models
- `lib/data/` — Offline legal-awareness lessons, examples, quizzes, and glossary
- `lib/state/` — `AppState` persisted locally with `shared_preferences`
- `lib/theme/` — Material 3 light and dark themes
- `lib/screens/` — `HomeShell`, `LearnScreen`, `TopicDetailScreen`, `QuizScreen`, `SavedScreen`, `ReferenceScreen`
- `lib/widgets/` — Reusable UI cards
