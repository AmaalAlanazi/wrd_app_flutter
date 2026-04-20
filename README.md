# 🕌 Wrd App

A simple Islamic Flutter application that helps users stay consistent with daily Adhkar (remembrances) through categorized dhikr, a digital rosary, and Qibla direction.

---

## 📖 Overview

Wrd App is a lightweight mobile application built with Flutter that provides useful Islamic tools in one place.
The app focuses on simplicity and accessibility so users can easily access daily Adhkar and perform Tasbeeh.

---

## ✨ Features

* 📚 Browse Adhkar by categories
* 📿 Digital Rosary (Tasbeeh Counter)
* 🧭 Qibla Direction
* 📱 Bottom Navigation Bar for easy access between screens
* ⚡ Smooth and structured navigation using GoRouter

---

## 🧱 Architecture
```text
ib
│
├── core
│   ├── cubits
│   │   ├── theme_cubit.dart
│   │   └── counter_cubit.dart
│   │
│   ├── routes
│   │   └── routes_app.dart
│   │
│   ├── services
│   │   └── location_service.dart
│   │
│   └── themes
│       └── theme_app.dart
│
├── screens
│   │
│   ├── home
│   │   ├── bloc
│   │   └── view
│   │
│   ├── adhkar_details
│   │   ├── bloc
│   │   └── view
│   │
│   ├── rosary
│   │   └── view
│   │
│   ├── allah_names
│   │   ├── bloc
│   │   └── view
│   │
│   ├── qibla
│   │   ├── bloc
│   │   └── view
│   │
│   └── time
│       └── view
│
└── main.dart
```
---

## ⚙️ State Management

State management is implemented using Bloc to separate business logic from the UI layer.

Benefits:

* predictable state changes
* cleaner UI code
* easier testing and scalability

---

## 🧭 Navigation

Navigation is handled using GoRouter.

The app uses ShellRoute to manage the Bottom Navigation Bar and screen transitions.

Example navigation flow:

Home → Rosary → Qibla

---

## 📦 Data Source

The application uses the Flutter package:

muslim_data_flutter

This package provides Islamic content including Adhkar data.

---

## 🛠 Technologies Used

* Flutter
* Flutter Bloc
* GoRouter
* muslim_data_flutter
* geolocator

## 🎥 App Demo

[Watch Demo Video](https://drive.google.com/file/d/1i8o8LFu3bb4ASSSwcqq_Jrj7qrzPjF63/view?usp=drivesdk)

---

## 👩‍💻 Authors

* Ghayda Albarqi – Flutter Developer
  GitHub: https://github.com/ghaydaLabs

* Amaal Alanazi – Flutter Developer
  GitHub: https://github.com/AmaalAlanazi
