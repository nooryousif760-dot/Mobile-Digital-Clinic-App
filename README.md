# Mobile Digital Clinic — Flutter

A bilingual, offline-first Flutter application for mobile digital clinics. It
contains patient, field staff, consultant, and administrator flows and is ready
to open from Android Studio.

Inter and Noto Kufi Arabic are bundled as local variable fonts, so typography
does not depend on an internet connection.

## Run

1. Install a current stable Flutter SDK and Android Studio.
2. From the repository root, run `flutter pub get`.
3. Open the repository in Android Studio.
4. Select an emulator or Android device and run `lib/main.dart`.

## Verification

```sh
dart format .
flutter analyze
flutter test
flutter build apk
```

## Local data

The application creates `mobile_digital_clinic.db` on startup using `sqflite`.
The schema includes users, patients, appointments, medical records,
prescriptions, medications, lab results, and an offline synchronization queue.
Bookings, vital signs, diagnoses, consultation notes, and prescriptions are
written locally and queued for synchronization.
