const CACHE='glassmentor-shell-v9';
const CORE=[
  './','./index.html','./manifest.webmanifest','./icon.svg','./stockfish-worker.js',
  './engine/stockfish-19-lite-single.js',
  './engine/stockfish-19-lite-single.wasm'
];
self.addEventListener('install',event=>{
  event.waitUntil(caches.open(CACHE).then(cache=>cache.addAll(CORE)).then(()=>self.skipWaiting()));
});
self.addEventListener('activate',event=>{
  event.waitUntil(caches.keys().then(keys=>Promise.all(keys.filter(key=>key!==CACHE).map(key=>caches.delete(key)))).then(()=>self.clients.claim()));
});
self.addEventListener('fetch',event=>{
  const request=event.request;
  const url=new URL(request.url);
  if(request.method!=='GET'||url.origin!==location.origin)return;
  event.respondWith(caches.match(request).then(cached=>{
    if(cached)return cached;
    return fetch(request).then(response=>{
      if(response.ok){
        const copy=response.clone();
        caches.open(CACHE).then(cache=>cache.put(request,copy));
      }
      return response;
    }).catch(()=>{
      // Only app navigations may fall back to the shell. Never return HTML
      // for a missing JS/WASM engine asset: that hides the real engine error.
      if(request.mode==='navigate')return caches.match('./index.html');
      return Response.error();
    });
  }));
});
