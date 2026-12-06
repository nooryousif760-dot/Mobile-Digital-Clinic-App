# Mobile Digital Clinic

Flutter + Dart Android application with Arabic and English support.

## Commands

- Install packages: `flutter pub get`
- Analyze: `flutter analyze`
- Test: `flutter test`
- Run from Android Studio: open the repository root, select an Android device, and run `lib/main.dart`
- Build APK: `flutter build apk`

## Structure

- `lib/main.dart` initializes SQLite and launches the app.
- `lib/app.dart` owns responsive navigation and maps every application screen.
- `lib/app_controller.dart` owns language, role, screen, login, and sync state.
- `lib/core/` contains the theme, design tokens, enums, and data models.
- `lib/data/app_database.dart` owns the SQLite schema, seed data, and writes.
- `lib/widgets/` contains shared visual components.
- `lib/screens/` is split by authentication, patient, clinical, and admin flows.

## Product rules

- Preserve Arabic/English parity and automatic RTL/LTR direction.
- Keep the medical green palette (`#087F72`) and large accessible controls.
- Queue locally written clinical data for later synchronization.
- Run `dart format .`, `flutter analyze`, and `flutter test` after changes.
