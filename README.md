# 100 Fonts – Offline Font Studio

A professional, offline-first Android text styling app with 100 selectable style presets, Unicode text conversion, live preview, and copy-to-clipboard.

## Features
- 100 named font/style presets in a searchable library.
- Live text conversion and preview.
- Copyable Unicode-styled text (not font-file formatting).
- Unlimited-length text input (subject to device memory).
- Works offline; no account, backend, or network permission required.
- Android APK build through GitHub Actions.

## Important compatibility note
Copied styles use Unicode characters so their appearance can travel with the text into apps such as WhatsApp. Unicode coverage is not identical to normal font formatting: some characters (especially symbols, accented letters, and non-Latin scripts) remain unchanged, and the receiving device/app chooses the glyph design. Different named presets can share the same underlying Unicode alphabet where Unicode has no distinct equivalent.

## Build
The GitHub Actions workflow generates the Android platform project with Flutter and builds a release APK. Download the APK from the workflow run's Artifacts section after a successful build.

## Local build
Install Flutter, then run:
```sh
flutter pub get
flutter create --platforms=android .
flutter build apk --release
```
The output is `build/app/outputs/flutter-apk/app-release.apk`.
