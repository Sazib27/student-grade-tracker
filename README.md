# Student Grade Tracker

A Flutter application that allows students to add subjects, track marks, calculate grades, and view a live result summary. The app uses **Provider** for state management and supports both **Light** and **Dark** themes.

---

## 📱 Features

* Add new subjects with marks
* Form validation

  * Subject name cannot be empty
  * Marks must be between **0 and 100**
* Display all subjects using **ListView.builder**
* Swipe to delete subjects using **Dismissible**
* Automatic grade calculation

  * **A** (80–100)
  * **B** (65–79)
  * **C** (50–64)
  * **F** (Below 50)
* Live result summary

  * Total subjects
  * Average marks
  * Overall grade
  * Number of passing subjects
* Bottom Navigation Bar for screen navigation
* Custom Light and Dark themes
* Provider state management (No `setState()` used)

---

## 🛠 Technologies Used

* Flutter
* Dart
* Provider

---

## 📂 Project Structure

```text
lib/
│
├── models/
│   └── subject.dart
│
├── providers/
│   ├── navigation_provider.dart
│   ├── subject_provider.dart
│   └── theme_provider.dart
│
├── screens/
│   ├── add_subject_screen.dart
│   ├── home_screen.dart
│   ├── subject_list_screen.dart
│   └── summary_screen.dart
│
├── theme/
│   └── app_theme.dart
│
├── widgets/
│   └── subject_tile.dart
│
└── main.dart
```

---

## 🚀 Getting Started

### Prerequisites

* Flutter SDK
* Dart SDK
* Visual Studio Code or Android Studio

---

### Installation

1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/student-grade-tracker.git
```

2. Open the project

```bash
cd student-grade-tracker
```

3. Install dependencies

```bash
flutter pub get
```

4. Run the application

```bash
flutter run
```

---

## 📋 Assignment Requirements Completed

* ✅ Subject class with private `_mark` field
* ✅ Grade getter
* ✅ `List<Subject>`
* ✅ Uses `.map()`
* ✅ Uses `.where()`
* ✅ Form validation
* ✅ `ListView.builder`
* ✅ `Dismissible`
* ✅ BottomNavigationBar
* ✅ Live Summary Screen
* ✅ Provider state management
* ✅ Zero `setState()` calls
* ✅ Custom Light & Dark Theme
* ✅ Uses `Theme.of(context)` for widget colors

---

## 👨‍💻 Author

**Sazib Hossain**

Premier University Chittagong

---

## 📄 License

This project was developed for educational purposes as a Flutter course assignment.
