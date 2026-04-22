// EXPERIMENT 11: Service Worker for E-Commerce PWA
// Handles: Install → Cache assets, Activate → Clean old cache, Fetch → Serve from cache

const CACHE_NAME = 'shopeasy-cache-v1';

// Assets to cache on install
const ASSETS_TO_CACHE = [
  '/',
  '/index.html',
  '/static/js/main.chunk.js',
  '/static/js/bundle.js',
  '/manifest.json',
  '/icons/icon-192x192.png',
  '/icons/icon-512x512.png',
];

// ─── INSTALL EVENT ───
// Triggered when service worker is first registered
// Caches all static assets
self.addEventListener('install', (event) => {
  console.log('[SW] Installing Service Worker...');
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => {
      console.log('[SW] Caching app shell assets');
      return cache.addAll(ASSETS_TO_CACHE);
    })
  );
  // Force new SW to activate immediately without waiting
  self.skipWaiting();
});

// ─── ACTIVATE EVENT ───
// Triggered after install, cleans up old caches
self.addEventListener('activate', (event) => {
  console.log('[SW] Activating Service Worker...');
  event.waitUntil(
    caches.keys().then((cacheNames) =>
      Promise.all(
        cacheNames
          .filter((name) => name !== CACHE_NAME)  // find old caches
          .map((name) => {
            console.log('[SW] Deleting old cache:', name);
            return caches.delete(name);            // delete old caches
          })
      )
    )
  );
  // Take control of all open tabs immediately
  self.clients.claim();
});

// ─── FETCH EVENT ───
// Intercepts every network request
// Strategy: Cache First → fallback to Network
self.addEventListener('fetch', (event) => {
  event.respondWith(
    caches.match(event.request).then((cachedResponse) => {
      if (cachedResponse) {
        console.log('[SW] Serving from cache:', event.request.url);
        return cachedResponse;                     // return cached version
      }
      console.log('[SW] Fetching from network:', event.request.url);
      return fetch(event.request).then((networkResponse) => {
        // Cache new responses dynamically
        if (!networkResponse || networkResponse.status !== 200) {
          return networkResponse;
        }
        const responseToCache = networkResponse.clone();
        caches.open(CACHE_NAME).then((cache) => {
          cache.put(event.request, responseToCache);
        });
        return networkResponse;
      });
    }).catch(() => {
      // Offline fallback for HTML pages
      if (event.request.destination === 'document') {
        return caches.match('/index.html');
      }
    })
  );
});