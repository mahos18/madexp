# Experiment 9 — Responsive E-Commerce UI (React + Material UI)

## What this app does
- 🛍️ Product grid with images, ratings, prices
- 🔍 Search bar to filter products
- 🏷️ Category filter chips (All, Electronics, Fashion, Kitchen)
- 🛒 Add to cart with quantity tracking
- 📦 Cart drawer (slide in from right) with total & delete
- ✅ Snackbar notification on add to cart
- 📱 Fully responsive (mobile + desktop)

---

## Step 1 — Install Node.js

Download and install from: **https://nodejs.org** (LTS version)

Verify install:
```bash
node -v
npm -v
```

---

## Step 2 — Create React App

```bash
npx create-react-app ecommerce-app
cd ecommerce-app
```

---

## Step 3 — Install Material UI

```bash
npm install @mui/material @emotion/react @emotion/styled @mui/icons-material
```

---

## Step 4 — Replace App.js

1. Open the project in VS Code:
```bash
code .
```
2. Go to `src/App.js`
3. **Select All** (`Ctrl+A`) → Delete
4. Paste the contents of `exp9_App.jsx`
5. Save (`Ctrl+S`)

---

## Step 5 — Run the App

```bash
npm start
```

App opens automatically at **http://localhost:3000** 🚀

---

## Folder Structure (only care about this)

```
ecommerce-app/
└── src/
    └── App.js    ← only file you touch!
```

---

## Features Explained

| Feature | MUI Component Used |
|---|---|
| Top navbar | `AppBar`, `Toolbar` |
| Cart icon with count | `Badge`, `IconButton` |
| Product cards | `Card`, `CardMedia`, `CardContent` |
| Responsive grid | `Grid` (xs=12, sm=6, md=4) |
| Search input | `TextField`, `InputAdornment` |
| Category filter | `Chip` |
| Cart sidebar | `Drawer`, `List` |
| Notification | `Snackbar`, `Alert` |

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `npm not found` | Install Node.js from nodejs.org |
| `Module not found @mui` | Run `npm install @mui/material @emotion/react @emotion/styled @mui/icons-material` |
| Blank screen | Check browser console for errors (`F12`) |
| Port 3000 busy | Run `npm start -- --port 3001` |