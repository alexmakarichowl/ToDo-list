# 🚀 Task Box: Minimalist ToDo App with Dual Theme Support

A modern, minimalist, and highly functional task management application (ToDo-list) built using **Flutter**. Task Vault emphasizes clean design, robust local storage, and a smooth user experience.

## 🌟 Key Highlights

* **Design First:** Focus on the Teal accent color (`#13E2A5`) and a deep, immersive dark theme.
* **Persistent & Fast:** Uses Hive for incredibly fast, reliable local storage.
* **Platform Agnostic:** Built with Flutter for smooth performance on both iOS and Android.

## ✨ Features Breakdown

| Feature | Description |
| :--- | :--- |
| 🌙 **Dual Theme System** | Seamless Dark/Light theme switching, persisted using `SharedPreferences`. |
| 💾 **Robust Data** | Tasks are stored locally with **Hive**, requiring zero setup. |
| ❌ **Red Strike-Through** | Completed tasks are marked with a distinct **red line** (`#EF5350`) for immediate visual feedback. |
| ➡️ **Swipe to Delete** | Intuitive task deletion using the `Dismissible` widget. |
| 👆 **Drag-and-Drop** | Reorder tasks effortlessly using `ReorderableListView`. |
| 📝 **Animated Input** | Clean, animated dialog box for adding new tasks with a custom "pop" effect (`Curves.easeOutBack`). |

---

## 🎨 Color Palette (Defined in `main.dart`)

The design uses a high-contrast color scheme for maximum clarity and style.

| Theme | Purpose | Hex Code | Variable |
| :--- | :--- | :--- | :--- |
| **Accent** | Primary interactive color (FAB, Checkbox border, Active Input) | `#13E2A5` | `accentTeal` |
| **Dark Theme** | Background color (Deep Navy) | `#1A1C3C` | `primaryDarkBackground` |
| **Dark Theme** | Card/Container color (Dark Indigo) | `#22254B` | `cardDarkColor` |
| **Light Theme** | Scaffold background (Soft White/Lavender) | `#EFEFFB` | `lightScaffold` |
| **Strike** | Line-through color for completed tasks | `#EF5350` | `redStrikeThrough` |

---

## 🛠️ Tech Stack

* **Flutter:** The framework.
* **Hive:** High-performance local NoSQL database.
* **Shared Preferences:** Simple data persistence for settings.
* **Google Fonts (Montserrat):** Used for typography consistency.

---

## ⚙️ Get Started

### 1. Prerequisites

* Flutter SDK (Tested with recent stable versions).
* Dart SDK.

### 2. Setup

```bash
# Clone the repository
git clone https://github.com/alexmakarichowl/ToDo-list.git
cd ToDo-list

# Install packages
flutter pub get