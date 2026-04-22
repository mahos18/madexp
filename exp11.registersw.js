// EXPERIMENT 11: Service Worker Registration
// Place this file in src/registerSW.js and call registerSW() from index.js

export function registerSW() {
  // Service workers only work in production + HTTPS (or localhost)
  if ('serviceWorker' in navigator) {
    window.addEventListener('load', () => {
      navigator.serviceWorker
        .register('/service-worker.js')
        .then((registration) => {
          console.log('[SW] Registered successfully. Scope:', registration.scope);

          // INSTALL: new SW found, waiting to install
          registration.addEventListener('updatefound', () => {
            const newSW = registration.installing;
            console.log('[SW] New Service Worker installing...');

            newSW.addEventListener('statechange', () => {
              console.log('[SW] State changed to:', newSW.state);

              // ACTIVATE: SW installed and now active
              if (newSW.state === 'activated') {
                console.log('[SW] Service Worker activated!');
                alert('App is ready to work offline! 🚀');
              }
            });
          });
        })
        .catch((error) => {
          console.error('[SW] Registration failed:', error);
        });
    });
  } else {
    console.warn('[SW] Service Workers not supported in this browser.');
  }
}

export function unregisterSW() {
  if ('serviceWorker' in navigator) {
    navigator.serviceWorker.ready.then((registration) => {
      registration.unregister();
      console.log('[SW] Unregistered.');
    });
  }
}