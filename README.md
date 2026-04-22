# 🐦 Flutter Experiments — UI Fundamentals

> A hands-on journey through Flutter's core widgets, layouts, navigation, and forms.

---

## 📋 Table of Contents

- [Getting Started](#-getting-started)
- [Experiment 2 — Common Widgets](#-experiment-2-common-widgets-in-flutter)
- [Experiment 3 — Layout Design](#-experiment-3-layout-design-using-widgets)
- [Experiment 4 — Icons, Images, Charts & Drawer](#-experiment-4-icons-images-charts--drawer)
- [Experiment 5 — Interactive Forms](#-experiment-5-interactive-form-using-form-widget)
- [Experiment 6 — Navigation, Routing & Gestures](#-experiment-6-navigation-routing--gestures)

---

## 🚀 Getting Started

Follow these steps to set up and run any experiment on your local machine.

### 1️⃣ Prerequisites

Make sure Flutter is installed and configured. Verify your setup by running:

```bash
flutter doctor
```

### 2️⃣ Create a New Project

```bash
flutter create my_app
cd my_app
```

### 3️⃣ Run the Project

```bash
flutter run
```

### 4️⃣ Replace `main.dart`

Navigate to the file:

```
lib/main.dart
```

Delete the existing boilerplate code and paste the experiment's source code.

### 5️⃣ Add Dependencies *(if required)*

Open `pubspec.yaml` and ensure the following is present:

```yaml
dependencies:
  flutter:
    sdk: flutter
```

Then install dependencies by running:

```bash
flutter pub get
```

---

## 🧪 Experiment 2: Common Widgets in Flutter

Flutter is a UI toolkit developed by Google that uses a **widget-based architecture**, where every element in the user interface is a widget. Widgets describe how the UI should look and behave.

### 🔹 Key Widgets Used

| Widget | Description |
|---|---|
| `Scaffold` | Provides the basic structure — app bar, body, floating button, drawer. Acts as a layout skeleton. |
| `AppBar` | Displays the top navigation bar with title, icons, and actions. |
| `Text` | Displays static or dynamic content with styling options like font size, color, and alignment. |
| `TextField` | Accepts user input. Widely used in forms and data entry screens. |
| `ElevatedButton` | A clickable button used to trigger actions such as submitting data. |
| `Checkbox` | Allows users to select or deselect options. |
| `ListView` | Displays scrollable lists of items efficiently. |
| `Icon` | Provides graphical representation for actions or information. |
| `SnackBar` | Displays temporary messages at the bottom of the screen. |
| `Card` | A Material Design container with rounded edges and shadow for grouping related data. |

### ✅ Conclusion

This experiment helps in understanding the **fundamental building blocks** of Flutter UI and how different widgets interact to create a complete interface.

---

## 🧪 Experiment 3: Layout Design Using Widgets

Layout design in Flutter is achieved using a combination of layout widgets that arrange UI elements in structured ways. This experiment focuses on organizing components effectively using various layout widgets.

### 🔹 Layout Widgets Explained

| Widget | Description |
|---|---|
| `Column` | Arranges widgets **vertically**. Useful for stacking elements one below another. |
| `Row` | Arranges widgets **horizontally**. Useful for placing elements side by side. |
| `Stack` | Allows **overlapping** of widgets. Useful for layered designs like banners. |
| `Expanded` | Distributes available space among children **dynamically**. |
| `Padding` | Adds space **inside** a widget to improve layout readability. |
| `SizedBox` | Creates **fixed spacing** between elements. |
| `Container` | A versatile widget used for styling — color, border, margin, alignment. |
| `Card` | Displays structured content in a visually appealing format. |

### 📌 Layout Principles Demonstrated

- ✔️ Proper alignment and spacing
- ✔️ Responsive UI design
- ✔️ Hierarchical structuring of widgets
- ✔️ Reusability of components

### ✅ Conclusion

This experiment demonstrates how **complex and responsive UI layouts** can be built using simple layout widgets in Flutter.

---

## 🧪 Experiment 4: Icons, Images, Charts & Drawer

Modern applications require visually rich interfaces. This experiment focuses on enhancing UI using visual elements like icons, images, and navigation drawers.

### 🔹 Components Used

#### 🔸 Icons
Icons provide intuitive visual cues for user actions and improve overall UX.

#### 🔸 Images — `Image.network`
Used to load and display images from the internet dynamically.

#### 🔸 Charts — `LinearProgressIndicator`
Represents data visually. In this experiment, it is used as a simple progress chart.

#### 🔸 Drawer
A side navigation panel that slides from the left, containing user details and navigation links.

### 📌 Importance

- 🎨 Improves user engagement
- 👁️ Makes UI visually appealing
- 🧭 Enhances navigation experience
- ⚡ Provides quick access to different sections

### ✅ Conclusion

This experiment highlights how **visual elements and navigation components** improve usability and overall application design.

---

## 🧪 Experiment 5: Interactive Form Using Form Widget

Forms are essential for collecting user input in applications such as login, registration, and feedback systems. Flutter provides powerful form handling capabilities using the `Form` widget.

### 🔹 Key Concepts

| Concept | Description |
|---|---|
| `Form` Widget | Acts as a container for form fields and manages validation. |
| `GlobalKey` | Uniquely identifies the form and accesses its state for validation. |
| `TextFormField` | Input field with built-in validation support. |
| Validation | Ensures user input meets specific criteria (e.g., valid email, password length). |
| Password Toggle | Allows users to show/hide password for better usability. |
| Loading Indicator | Displays progress during form submission. |

### 📌 Advantages

- 🔒 Ensures data accuracy
- 🙋 Improves user experience
- 🚫 Prevents invalid inputs
- 💬 Provides real-time feedback to users

### ✅ Conclusion

This experiment demonstrates how to create **secure and user-friendly forms** with validation and interactivity.

---

## 🧪 Experiment 6: Navigation, Routing & Gestures

Navigation is a crucial part of mobile applications, allowing users to move between different screens. Flutter provides a powerful navigation system along with gesture handling.

### 🔹 Navigation Concepts

| Method | Description |
|---|---|
| `Navigator.push()` | Moves to a **new screen**. |
| `Navigator.pop()` | Returns to the **previous screen**. |
| `Navigator.pushNamed()` | Uses predefined route names for navigation. |
| Named Routes (`/`, `/home`) | Simplifies navigation management across the app. |

### 🔹 Gesture Handling

| Widget | Description |
|---|---|
| `GestureDetector` | Detects user interactions — tap, double tap, long press. |
| `Dismissible` | Enables **swipe-to-delete** functionality in lists. |

### 📌 Application Flow

```
Login Page  ──►  Todo List Page  ──►  Task Detail Page
```

- 🔄 Smooth transitions between screens
- 👆 Interactive UI with gestures

### ✅ Conclusion

This experiment demonstrates how to build **multi-screen applications** with smooth navigation and interactive gesture-based controls.

---

## 📁 Project Structure

```
my_app/
├── lib/
│   └── main.dart        ← Paste experiment code here
├── pubspec.yaml         ← Add dependencies here
├── android/
├── ios/
└── README.md
```

---

## 🛠️ Tech Stack

- **Framework**: Flutter (Dart)
- **Design**: Material Design 3
- **Platform**: Android / iOS / Web

---

> 💡 *Each experiment is self-contained. Simply replace `main.dart` with the respective experiment's code and run `flutter run`.*
