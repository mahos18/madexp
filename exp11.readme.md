# Experiment 11 — Service Worker: Code, Register, Install & Activate

## What is a Service Worker?
A Service Worker is a JavaScript file that runs **in the background**, separate from the web page.
It acts as a **proxy between your app and the network**, enabling:
- ✅ Offline support (serve cached pages without internet)
- ✅ Faster load times (serve from cache)
- ✅ Background sync and push notifications

---

## Service Worker Lifecycle

```
Register → Install → Activate → Fetch (intercept requests)
```

| Event | When it fires | What we do |
|---|---|---|
| `install` | First time SW is registered | Cache all static assets |
| `activate` | After install, old SW replaced | Delete old caches |
| `fetch` | Every network request | Serve from cache or network |

---

## Files in this Experiment

| File | Location | Purpose |
|---|---|---|
| `service-worker.js` | `public/service-worker.js` | The actual service worker |
| `registerSW.js` | `src/registerSW.js` | Registers the SW from React app |

---

## Step 1 — Place the files

```
ecommerce-app/
├── public/
│   ├── service-worker.js   ← place here
│   └── index.html
└── src/
    ├── registerSW.js       ← place here
    └── index.js
```

---

## Step 2 — Call registerSW() in index.js

Open `src/index.js` and add:

```js
import { registerSW } from './registerSW';

// at the bottom of the file:
registerSW();
```

Full `src/index.js` should look like:

```js
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';
import { registerSW } from './registerSW';

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(<App />);

registerSW();
```

---

## Step 3 — Build the app (SW only works in production)

```bash
npm run build
npx serve -s build
```

Open **http://localhost:3000**

---

## Step 4 — Verify in Browser (DevTools)

1. Open Chrome DevTools → `F12`
2. Go to **Application** tab
3. Click **Service Workers** in sidebar

You should see:
```
service-worker.js    Status: activated and running ✅
```

4. Click **Cache Storage** → `shopeasy-cache-v1`
   → You'll see all cached files listed ✅

---

## Step 5 — Test Offline Mode

1. In DevTools → **Application → Service Workers**
2. Check **"Offline"** checkbox
3. Refresh the page

→ App still loads! That's the service worker serving from cache 🎉

---

## How Cache-First Strategy Works

```
Request comes in
      ↓
Is it in cache?
   YES → return cached response ✅ (fast!)
   NO  → fetch from network
           ↓
        Save to cache for next time
           ↓
        Return network response
```

---

## Console Logs to Expect

Open DevTools Console after loading:
```
[SW] Registered successfully. Scope: http://localhost:3000/
[SW] New Service Worker installing...
[SW] State changed to: installing
[SW] State changed to: installed
[SW] State changed to: activating
[SW] State changed to: activated
[SW] Service Worker activated!
```

On page refresh (assets served from cache):
```
[SW] Serving from cache: http://localhost:3000/
[SW] Serving from cache: http://localhost:3000/static/js/bundle.js
```

---

## Troubleshooting

| Problem | Fix |
|---|---|
| SW not showing in DevTools | Make sure you ran `npm run build` + `serve` |
| SW not updating | Click "Update" in DevTools → Application → Service Workers |
| Old cache persists | Click "Clear Storage" in Application tab |
| SW not registering | Check browser console for errors |