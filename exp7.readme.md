# Experiment 7 — Flutter + Firebase Setup Guide

## What this app does
- Stores todo tasks in **Firebase Firestore** (cloud database)
- Reads data in **real-time** using `StreamBuilder`
- Supports **Add**, **Toggle done**, and **Delete** from Firestore

---

## Step 1 — Add Firebase packages

Open `pubspec.yaml` and add under `dependencies`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^3.3.0
  cloud_firestore: ^5.2.0
```

Then run:
```bash
flutter pub get
```

---

## Step 2 — Create Firebase Project

1. Go to **https://console.firebase.google.com**
2. Click **Add Project** → name it (e.g. `todo-app`) → Continue
3. Disable Google Analytics (optional) → **Create Project**

---

## Step 3 — Install FlutterFire CLI

Run these in your terminal:

```bash
dart pub global activate flutterfire_cli
```

Make sure you're logged into Firebase:
```bash
firebase login
```

---

## Step 4 — Configure Firebase for your Flutter app

Inside your Flutter project folder, run:

```bash
flutterfire configure
```

- Select your Firebase project from the list
- Select platforms: **Android** (and iOS if needed)
- This auto-generates `lib/firebase_options.dart` ✅

---

## Step 5 — Update main.dart import

At the top of `main.dart`, the app calls:
```dart
await Firebase.initializeApp();
```
This works automatically after `flutterfire configure` generates `firebase_options.dart`.

> ⚠️ If you get an error, change to:
> ```dart
> await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
> ```
> And add this import:
> ```dart
> import 'firebase_options.dart';
> ```

---

## Step 6 — Set up Firestore Database

1. In Firebase Console → go to **Firestore Database**
2. Click **Create Database**
3. Choose **Start in test mode** (allows read/write without auth)
4. Select your region → **Enable**

---

## Step 7 — Android Setup (important!)

Open `android/app/build.gradle` and make sure:

```gradle
minSdkVersion 21   // change from 16 to 21
```

Also check `android/build.gradle` has Google services classpath — FlutterFire adds this automatically.

---

## Step 8 — Run the app

```bash
flutter run
```

Add a task → check **Firebase Console → Firestore → todos collection** — you'll see data appear live! 🔥

---

## Firestore Data Structure

```
todos (collection)
 └── {auto-id} (document)
       ├── title: "Buy groceries"
       ├── done: false
       └── createdAt: Timestamp
```

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `google-services.json` missing | Run `flutterfire configure` again |
| `minSdkVersion` error | Set `minSdkVersion 21` in `android/app/build.gradle` |
| Firestore permission denied | Set Firestore to **test mode** in console |
| `firebase_options.dart` not found | Run `flutterfire configure` |