# GlassMentor — Product & Engineering Plan

**Direction:** Build an original, high-quality chess learning and analysis product inspired by familiar chess workflows. Recreate useful capabilities independently; do not copy Chess.com's branding, proprietary code, private data, or exact visual assets.

**Current status:** The public site is an early prototype, not a production chess platform. Treat its current single-page implementation as a feature reference and migration source, not the long-term architecture.

## 1. Product principles
1. **Correctness before labels.** Evaluations, classifications, opening names, and spoken explanations must come from reproducible chess data. Never fabricate a Brilliant move or opening.
2. **Analysis follows the selected position.** Previous, Next, Start, End, move-list selection, board navigation, and variation selection all select one canonical position. The controller cancels stale work and analyzes that exact position.
3. **Explain, don't just score.** Explain what changed, why a move is strong or weak, the best alternative, and the consequence in plain language.
4. **Mobile first.** Support Android-sized screens, touch, low-memory devices, and intermittent connections.
5. **Free core.** Local chess, engine analysis, PGN import/export, and review should not require payment.
6. **Privacy by default.** Games and analysis stay on-device unless cloud sync or sharing is explicitly enabled.
7. **App-ready.** Build a responsive web app/PWA first, then package the same app for Android with Capacitor.

## 2. Product scope

### Board and play
- Responsive touch board, legal-move hints, last-move highlights, check indicator, coordinates, themes, piece sets, orientation flip, and accessible controls.
- Human vs local Stockfish; side selection, difficulty, undo, resign, new game, optional clocks, and PGN export.
- Analysis-board mode for entering moves, exploring variations, and returning to the main line.
- No essential action depends on hover.

### Import and history
- PGN paste and file import; validate malformed games and explain errors.
- Multiple games, headers, comments, NAG annotations, variations, and common encodings.
- Export main line and annotated PGN.
- Local game library with rename, delete, search, replay.
- Never silently discard comments or variations.

### Live analysis board
- One canonical selected ply and FEN; every navigation control uses the same controller.
- Previous, Next, Start, End, jump-to-move, keyboard arrows, and move-list selection.
- Automatically analyze selected position with queued/running/ready/error state.
- Show evaluation, mate score, depth, nodes/time when available, principal variation, and candidate lines.
- Cancel or ignore stale engine responses after rapid navigation.
- Play candidate moves, create variations, return to main line.
- Evaluation graph synchronized with current move; tapping graph jumps to that ply.

### Game review and coaching
- Summary: result, players, opening, total moves, estimated accuracy (clearly identified as GlassMentor's estimate), review completeness.
- Classifications: Brilliant, Great, Best, Excellent, Good, Inaccuracy, Mistake, Blunder. Rules must be documented, calibrated, and conservative.
- A true sacrifice/tactical resource must be verified before Brilliant. If confidence is insufficient, say 'Brilliant candidate' or leave unclassified.
- Move cards: played move, classification, evaluation before/after, centipawn or win-probability swing, best move, principal variation, plain-language reason.
- Key moments: turning points, missed wins, forced tactics, defensive resources, game-changing blunders.
- Filters, jump-to-move, side-by-side summaries, synchronized graph.
- Retry mistakes training mode: hide answer, let player find a better move, then explain.
- Distinguish fully analyzed games from partially analyzed games.

### Opening explorer
- Identify opening from actual move sequence, not only PGN header.
- Show opening name, ECO code, recognized variation, and last matched move.
- Use a legally usable, versioned opening dataset with attribution.
- If not found, say 'Opening not identified' rather than guessing.
- Later: continuations/statistics only when source data supports them.

### Spoken coach
- Optional automatic speech on navigation; replay/speak and mute controls.
- Announce side, move number, SAN, classification, opening context, evaluation change, and one concise reason.
- Speak after selected position analysis is ready; cancel queued speech when navigation changes.
- Browser speech synthesis first; Android native TTS via Capacitor adapter later.
- Captions/text equivalent for every spoken explanation.

### Future app capabilities
- Android packaging with Capacitor, app icon/splash, safe areas, offline assets, native TTS.
- Optional accounts and encrypted cloud sync only after local product is stable.
- Optional puzzles, lessons, daily practice, progress trends, shareable studies.
- Online multiplayer is a separate major project requiring server-authoritative clocks, matchmaking, anti-cheat policy, and operations. Do not mix it into the first analysis release.

## 3. Proposed engineering architecture

Move away from the monolithic HTML/JavaScript file in controlled stages.

- **Frontend:** TypeScript + React + Vite; component-driven responsive UI.
- **Board:** Chessground (or another maintained board component) behind an adapter. Board rendering stays separate from chess rules.
- **Rules/notation:** chess.js for legal moves, FEN, SAN, PGN parsing and validation; add edge-case tests.
- **Engine:** Stockfish WebAssembly in a dedicated Web Worker. Pin a known release and checksum; host JS/WASM on the same origin.
- **UCI controller:** Typed service owns worker lifecycle, uci/isready handshakes, timeouts, stop, position, go, parsing info/bestmove, and stale-request IDs.
- **Analysis domain:** Pure TypeScript services transform engine scores and move deltas into classifications and explanations. UI must not implement chess grading.
- **Persistence:** IndexedDB for games, settings, analysis cache, and opening data. Version schemas and migrations.
- **PWA:** Service worker with explicit versioned assets and safe update flow. Never cache an HTML fallback as a successful engine binary.
- **Testing:** Vitest unit tests, Playwright browser workflows, and real Android Chrome smoke tests.
- **Android:** Capacitor after PWA stabilizes. Keep engine assets local in the packaged app so first launch does not depend on a CDN.
- **Backend (later, optional):** API only for accounts/cloud sync/social features. Local play and review must work without it.

### Suggested repository structure
    src/
      app/                 # routes, app shell, providers
      components/           # reusable UI
      features/
        board/              # board view and interactions
        play/               # human vs engine
        analysis/           # selected position, variations, graph
        review/              # report, move labels, key moments
        openings/            # opening lookup and explorer
        coach/               # explanations and speech
        games/               # PGN import/export and local library
      chess/
        rules/               # chess.js adapter
        notation/            # PGN/SAN helpers
        engine/              # UCI worker/controller
        evaluation/          # score normalization and deltas
        classification/      # documented move grading rules
      data/openings/         # attributed/versioned opening dataset
      storage/               # IndexedDB repositories and migrations
      platform/              # web speech, native TTS, haptics adapters
      styles/
    tests/
      unit/
      fixtures/              # known tactical positions and PGN games
      e2e/
    public/engine/            # pinned Stockfish JS/WASM assets
    docs/
      PRODUCT_PLAN.md
      ARCHITECTURE.md
      ENGINE_PROTOCOL.md
      MOVE_CLASSIFICATION.md
      RELEASE_CHECKLIST.md

## 4. Delivery roadmap and exit criteria

### Phase 0 — Stabilize prototype
- Record current features and defects.
- Verify Stockfish from clean browser cache and installed PWA.
- Add diagnostics: worker loaded, WASM loaded, UCI ready, analysis running, timeout/error.
- Fix service-worker cache rules and add smoke tests.
**Exit:** clean install loads engine, completes legal game, imports/exports PGN, analyzes selected position on Android Chrome.

### Phase 1 — Foundation rebuild
- Create TypeScript/Vite app and domain boundaries.
- Port legal board interaction, game state, PGN import/export, local storage.
- Add unit/e2e tests and CI build.
**Exit:** no core chess state lives only in DOM; all game state is testable and reproducible.

### Phase 2 — Reliable engine and live analysis
- Implement typed UCI worker controller and startup/timeout/error handling.
- Implement canonical position navigation and stale-request cancellation.
- Add candidate lines, variations, evaluation graph, analysis cache.
**Exit:** rapidly navigating 20+ positions never displays a result for the wrong position; worker recovers from stop/restart; packaged offline assets work.

### Phase 3 — Complete game review
- Add review pipeline, report, side summaries, graph, move cards, filters, key moments, retry mistakes.
- Implement documented classification rules with fixtures for tactical and quiet positions.
- Add PGN comments and annotations export.
**Exit:** every move has an explainable result or explicit 'not enough analysis' state; no fabricated labels.

### Phase 4 — Openings and coach
- Integrate attributed opening data and ECO lookup.
- Build explanations from actual engine lines and move features.
- Add speech queue, cancellation, settings, captions, Android TTS adapter.
**Exit:** opening labels match move sequence; speech never narrates a stale position and can be disabled globally.

### Phase 5 — Product polish and Android app
- Mobile-first redesign, accessibility, performance, low-memory testing, offline update behavior.
- Accessibility and install/uninstall testing.
- Package with Capacitor; configure app identity, icon, splash, permissions, and release signing.
**Exit:** release candidate passes checklist on Android Chrome and at least one installed Android build.

### Phase 6 — Optional expansion
- Cloud sync/accounts, puzzles, training plans, statistics, sharing, and separately online multiplayer.
**Exit:** every feature has privacy model, security review, tests, and operational plan.

## 5. Quality gates

Every release must pass:
- TypeScript typecheck, lint, unit tests, production build.
- Chess correctness: legal moves, check/checkmate/stalemate, promotions, castling, en passant, repetition, SAN/FEN/PGN round trips.
- Engine: asset availability, checksum, worker startup, UCI handshake, ready timeout, stop/restart, mate scores, MultiPV parsing, stale-response rejection.
- Review fixtures: known best moves, blunders, tactical sacrifices, quiet moves, forced moves, and positions where Brilliant must not be assigned.
- Playwright: new game, play engine, import PGN, navigate start/previous/next/end, select move, live analysis, review filters, retry mistake, export PGN.
- Mobile viewport checks and Android Chrome smoke test.
- PWA update and offline test from clean install.
- Never describe a release as working until relevant end-to-end checks pass.

## 6. Product integrity
- Use original name, logo, colors, layouts, copy, and visual assets.
- Do not copy Chess.com's source, proprietary assets, private APIs, private datasets, or protected branding.
- Public chess concepts and common product capabilities can be implemented independently.
- Review labels and accuracy are GlassMentor estimates, not claims of equivalence to proprietary systems.
- Maintain third-party notices and attribution for engines, libraries, and opening datasets.

## 7. First implementation priorities
1. Make Stockfish startup deterministic and observable; no infinite 'Downloading' state.
2. Establish one canonical source of game/position state and route all navigation through it.
3. Build a polished analysis workspace around selected position and live engine lines.
4. Implement a complete, testable review pipeline with honest move grades and explanations.
5. Add opening identification and synchronized spoken coaching.
6. Package the stable web app as an Android app.

**Definition of done:** A player can import a real PGN, navigate any position, receive correct live analysis, understand important moves, practice mistakes, identify the opening, hear a synchronized coach, and repeat the workflow reliably offline on Android.