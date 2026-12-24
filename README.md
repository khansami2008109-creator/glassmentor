# GlassMentor ♞

GlassMentor is an installable, mobile-first chess learning app. It keeps the interface lightweight and stores saved games and progress in the browser on your device.

## Included in this release

- Responsive liquid-glass inspired interface.
- Interactive chessboard with legal move validation through chess.js.
- PGN import from Chess.com, Lichess, and other chess tools.
- Move-by-move review, board flip, and keyboard navigation.
- Spoken move narration through device speech synthesis.
- Basic opening-family recognition.
- Save and reopen games locally; export PGN.
- Practice prompts and hints based on the current game.
- Local progress counters.
- Installable PWA shell with service-worker caching.

## Current limitations (clearly stated)

This release does **not** yet include Stockfish-grade analysis, verified top-three engine lines, automatic Chess.com/Lichess username sync, cloud backup, or a compiled Android APK. It intentionally does not invent engine scores. Username sync requires account/API integration and authorization. Native Android packaging and Stockfish integration remain follow-up work.

## Run and install

Serve the repository root over HTTPS or localhost and open it in a modern browser. The chess rules library is loaded from a CDN on first use, so internet access is required for the initial load. Use the browser's Add to Home Screen / Install option to add GlassMentor to your phone.

## Privacy

PGNs and saved-game data stay in local browser storage. This release does not connect to or upload games to any account.

## Roadmap

1. Integrate a properly licensed Stockfish WebAssembly build and validate MultiPV, per-move evaluation, mate scores, and move classification.
2. Add full opening database recognition and richer tactical motif explanations.
3. Add puzzles from a user's mistakes, retry mode, and themed lessons.
4. Add opt-in Chess.com/Lichess username imports, rate-limit handling, and clear privacy controls.
5. Add native Android packaging, offline engine assets, accessibility checks, and signed release builds.

GlassMentor is independent and is not affiliated with Chess.com or Lichess.