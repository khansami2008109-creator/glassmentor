# GlassMentor

GlassMentor is a chess-game review app with a liquid-glass interface. The supplied starting point is the original **Chess game review** HTML app; the Android wrapper and engine integration are being brought under version control here.

## Project goals

- Preserve the original game-review experience and visual design.
- Import PGN games from Chess.com, Lichess, and other PGN sources.
- Provide move-by-move explanations, evaluation, and candidate lines.
- Add reliable on-device Stockfish analysis where supported.
- Support spoken coaching using Android text-to-speech.
- Work offline after installation, with a mobile-friendly interface.

## Repository status

This repository is the project workspace, not a claim that an APK has already been built. The original HTML source and the implementation notes are separate conversation uploads; they must be integrated and tested before a release can be called complete. Native Stockfish binaries must be built or obtained for supported Android ABIs and distributed with their GPLv3 license and corresponding source.

## Build

The Android project will use Gradle and the GitHub Actions workflow in `.github/workflows/android.yml`. Open the repository in Android Studio or run:

```bash
./gradlew assembleDebug
```

The debug APK is produced at `app/build/outputs/apk/debug/app-debug.apk`.

## Quality checklist

Before release, verify PGN parsing, legal move navigation, evaluation orientation, engine timeout/cancellation, offline startup, Android navigation, voice interruption, accessibility, and a clean build plus physical-device smoke test.

## License

The application code in this repository is intended to be released under the MIT License. Stockfish is a separate GPLv3 component; its license and source-distribution obligations must be preserved if it is bundled.
