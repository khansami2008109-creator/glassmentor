/* Self-hosted Stockfish worker. The Pages build downloads the matching official JS/WASM pair. */
const ENGINE_SCRIPT = './engine/stockfish-19-lite-single.js';
const ENGINE_WASM_DIR = new URL('./engine/', self.location.href).href;
self.Module = {
  locateFile(path) {
    return ENGINE_WASM_DIR + path;
  }
};
try {
  importScripts(ENGINE_SCRIPT);
} catch (error) {
  self.postMessage('info string Stockfish script load failed: ' + (error && error.message || error));
  throw error;
}
