# Release checklist

- [ ] Original supplied HTML review app integrated without losing existing features.
- [ ] Android WebView shell loads local assets; core UI has no remote dependency.
- [ ] Stockfish engine packaged for each declared ABI; version, GPLv3 license, and corresponding source recorded.
- [ ] UCI parsing handles MultiPV, mate scores, cancellation, and stale output safely.
- [ ] Candidate lines are legal and shown from the correct side-to-move perspective.
- [ ] Opening names come from a maintained opening database, not guessed from a short prefix list.
- [ ] Coach speech uses Android TextToSpeech and can be stopped immediately.
- [ ] PGN edge cases tested: comments, NAGs, variations, headers, promotions, castling, en passant, and checkmate.
- [ ] Unit and instrumentation tests pass.
- [ ] GitHub Actions produces a debug APK.
- [ ] APK smoke-tested on a physical Android device.
- [ ] Privacy, offline behavior, attribution, and third-party licenses reviewed.
