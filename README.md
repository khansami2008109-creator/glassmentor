# GlassMentor ♞

A mobile-first chess review and training app with a glass-inspired interface.

## Features in this release

- Interactive chessboard with legal move validation (chess.js).
- PGN import, move-by-move navigation, board flip, and keyboard controls.
- **Stockfish 19 Lite single-threaded WebAssembly analysis** in a dedicated Web Worker.
- MultiPV top-three candidate lines with SAN notation and engine evaluations.
- Review-all-moves mode that compares each played move with the engine's top-three candidates. Labels are candidate-rank guidance, not centipawn-loss or official Chess.com classifications.
- Spoken move narration using device speech synthesis.
- Basic opening-family recognition.
- Local saved games, PGN export, practice prompts, and progress counters.
- Installable PWA shell with service-worker caching.

## Run

Serve this repository over HTTPS or localhost. Open the site in a modern browser and use Add to Home Screen / Install. The chess rules library is loaded from a CDN. Stockfish 19 Lite downloads on first analysis from jsDelivr (about 1.7 MB) and runs locally in a browser worker. Internet is required for these first downloads; the engine computation itself runs on the device.

## Honest limitations

- The current review labels compare played moves with the engine's top-three MultiPV candidates; they are not centipawn-loss-calibrated labels and do not claim to detect brilliant moves or blunders with tournament-grade certainty.
- Full account sync with Chess.com/Lichess, cloud backup, a large opening database, advanced tactic motif explanations, and a compiled Android APK are not included yet.
- The engine is the lite single-threaded Stockfish build, selected for mobile compatibility and small download size. It is not the 94 MB full engine.

## Privacy

PGNs and saved-game data remain in local browser storage. Analysis runs in the browser. No Chess.com or Lichess account is connected by this release.

## Licensing

Stockfish is GPL-3.0. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). GlassMentor is independent and is not affiliated with Stockfish, Chess.com, or Lichess.
