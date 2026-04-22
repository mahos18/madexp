# Experiment 10 — PWA Web App Manifest (Add to Home Screen)

## What is a Web App Manifest?
A `manifest.json` is a JSON file that tells the browser metadata about your web app:
- App name, icons, colors
- How it looks when installed (fullscreen, standalone)
- Enables **"Add to Home Screen"** on Android/iOS
- Makes your site behave like a native app

---

## Manifest Fields Explained

| Field | Value | Meaning |
|---|---|---|
| `name` | ShopEasy - Online Store | Full app name shown on install prompt |
| `short_name` | ShopEasy | Name shown under icon on home screen |
| `description` | ... | Short description of the app |
| `start_url` | `/` | Page that opens when app is launched |
| `display` | `standalone` | Hides browser UI (looks like native app) |
| `orientation` | `portrait` | Locks screen orientation |
| `background_color` | `#1a1a2e` | Splash screen background color |
| `theme_color` | `#1a1a2e` | Color of status bar / title bar |
| `scope` | `/` | Which URLs are part of the app |
| `icons` | array | App icons for different screen sizes |
| `shortcuts` | array | Long-press shortcuts on home screen icon |
| `screenshots` | array | Shown in install prompt on Chrome |

### `display` options:
- `standalone` — no browser UI, feels like native app ✅ (use this)
- `fullscreen` — completely fullscreen
- `minimal-ui` — shows minimal browser controls
- `browser` — normal browser tab

---

## Step 1 — Place manifest.json in your project

For **React app** (from Exp 9):
```
ecommerce-app/
└── public/
    ├── manifest.json   ← place here
    ├── index.html
    └── icons/          ← create this folder with icon images
```

The `public/manifest.json` is already created by `create-react-app` — just **replace its contents** with our file.

---

## Step 2 — Link manifest in index.html

Open `public/index.html` and make sure this line exists in `<head>`:

```html
<link rel="manifest" href="%PUBLIC_URL%/manifest.json" />
<meta name="theme-color" content="#1a1a2e" />
```

`create-react-app` adds this automatically ✅

---

## Step 3 — Add Icons

You need icon images in `public/icons/` folder.

**Easy way — generate all sizes at once:**
1. Go to **https://www.pwabuilder.com/imageGenerator**
2. Upload any square logo image
3. Download → copy the icons to `public/icons/`

**Minimum required icons:**
- `icon-192x192.png` — required for Android install
- `icon-512x512.png` — required for splash screen

---

## Step 4 — Add a Service Worker (required for PWA)

React apps need a service worker to be installable.

In `src/index.js`, change:
```js
// FROM:
serviceWorkerRegistration.unregister();

// TO:
serviceWorkerRegistration.register();
```

If using plain `create-react-app`, install the PWA template instead:
```bash
npx create-react-app ecommerce-app --template cra-template-pwa
```

---

## Step 5 — Build and Test

```bash
npm run build
npx serve -s build
```

Open **http://localhost:3000** on your phone browser (Chrome Android).

You'll see: **"Add ShopEasy to Home Screen"** banner at the bottom! 🎉

---

## Step 6 — Verify Manifest in Browser

1. Open Chrome DevTools (`F12`)
2. Go to **Application** tab
3. Click **Manifest** in sidebar
4. You'll see all manifest fields loaded ✅

---

## PWA Checklist

| Requirement | Status |
|---|---|
| `manifest.json` linked in HTML | ✅ |
| Icons (192x192 + 512x512) present | ✅ |
| `start_url` is valid | ✅ |
| `display: standalone` set | ✅ |
| Served over HTTPS (or localhost) | ✅ |
| Service Worker registered | ✅ |

---

## How "Add to Home Screen" works

**Android (Chrome):**
- Visit the site → Chrome shows install banner automatically
- Or: 3-dot menu → "Add to Home Screen"

**iOS (Safari):**
- Visit the site → Share button → "Add to Home Screen"

Once added, app opens in `standalone` mode — no browser UI, just your app! 📱