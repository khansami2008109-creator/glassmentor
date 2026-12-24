# GlassMentor ♞

GlassMentor is a mobile-first chess review and training app with a liquid-glass inspired interface.

## Features

- Interactive legal chessboard powered by chess.js, with board flip and move navigation.
- Play against Stockfish locally as White or Black, with selectable engine search depth, undo, resignation, position analysis, and PGN export.
- PGN import, local game saving, PGN export, and review history.
- **Stockfish 19 Lite single-threaded WebAssembly engine** running in a browser worker.
- MultiPV top-three candidate moves and engine position evaluation.
- Full-game review that compares the best pre-move evaluation with the resulting position evaluation to estimate centipawn loss. Labels: Best, Excellent, Good, Inaccuracy, Mistake, Blunder. These are depth-limited engine estimates, not official Chess.com labels; brilliant-move detection is not implemented.
- Public game import from Chess.com and Lichess by username. Only public games are fetched; no passwords or account login are requested.
- Spoken move narration using browser speech synthesis.
- Opening-family recognition, practice prompts, local progress counters, and saved games.
- Installable PWA shell with service-worker caching.

## Run and install

Serve the repository over HTTPS or localhost and open it in a modern browser. Use Add to Home Screen / Install to add it to a phone. The chess rules library is loaded from a CDN. Stockfish 19 Lite downloads on first analysis from jsDelivr and runs locally in a worker. Internet is needed for first-time downloads and public game imports.

## Analysis notes

The game-review mode evaluates the position before each move and the position after that move, then estimates centipawn loss from the mover's perspective. It currently uses depth 10 for game review and depth 14 for a single-position analysis. These settings are intentionally modest for mobile devices. Deeper analysis is slower and may produce different evaluations. Mate scores are represented as large evaluation values for broad classification. Engine labels should be treated as training guidance, not an authoritative tournament report.

## Limitations

- No automatic brilliant-move / sacrifice classification or Chess.com-specific performance score.
- Opening recognition is a lightweight first-move-pattern classifier, not a complete ECO opening database.
- Public username imports are limited to recent games (latest Chess.com archive or up to 20 Lichess games); private games are not available.
- No cloud backup or cross-device account sync.
- This repository contains an installable web app, not a signed native Android APK. Native packaging and release signing remain separate work.
- Lite Stockfish is weaker than the full 94 MB build, but avoids cross-origin isolation requirements and is more practical on phones.

## Privacy

Imported PGNs and saved games remain in local browser storage. Public game retrieval sends the entered username to the selected provider's public API. No account password or private token is requested.

## Licensing

Stockfish.js 19.0.2 is GPL-3.0. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). GlassMentor is independent and is not affiliated with Stockfish, Chess.com, or Lichess.
