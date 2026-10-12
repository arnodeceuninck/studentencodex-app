# codex

A Flutter app for browsing codices.

## Run On An Android Phone

1. Connect your phone with USB debugging enabled.
2. Verify Flutter can see the phone:

	flutter devices

3. Get dependencies:

	flutter pub get

4. Fastest way to run in debug mode:

	flutter run -d <device_id>

5. Or build and install a debug APK manually:

	flutter build apk --debug
	flutter install -d <device_id> --use-application-binary build/app/outputs/flutter-apk/app-debug.apk

6. For a release APK:

	flutter build apk --release

Tip: If adb is not on PATH, use flutter install (as above) instead of adb install.

## Build For Play Store

Make sure signing keys are set up, then run:

flutter build appbundle

More info: https://docs.flutter.dev/deployment/android

## Random notes
Main structure of this project is based on this article: https://medium.com/@ishanakilas8/flutter-searching-list-view-with-json-data-657b422aff6b

assets/search.json is generated from this jekyll repo: https://github.com/arnodeceuninck/studentencodex
Just run it, this generates code from the search.json file. Copy paste the output (_site/search.json) to assets/search.json

Build apk: flutter build apk --split-per-abi
