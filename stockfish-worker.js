/* GlassMentor Stockfish 19 Lite single-threaded worker.
 * Engine files are served by jsDelivr from the official stockfish npm package.
 * Stockfish is GPL-3.0; see THIRD_PARTY_NOTICES.md.
 */
const ENGINE_BASE = 'https://cdn.jsdelivr.net/npm/stockfish@19.0.2/bin/';
self.Module = {
  locateFile: function(path) {
    return ENGINE_BASE + path;
  }
};
importScripts(ENGINE_BASE + 'stockfish-19-lite-single.js');
