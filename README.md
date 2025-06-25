# Urolog

![Flutter](https://img.shields.io/badge/flutter-v3.32.4-blue?logo=flutter)
![Build](https://img.shields.io/badge/build-passing-brightgreen)
![Platform](https://img.shields.io/badge/platform-android%20%7C%20ios-blue)
![License](https://img.shields.io/badge/license-Commercial-red)

**Urolog** is a Flutter-based application developed under the **Apbatech E-LogBook Project**. It is tailored for digital documentation and management of urological procedures and cases.

---

## 📦 Getting Started

### 1. Install Dependencies

```sh
flutter pub get
```

###  2. Code Generation
a. Watch Mode (Live rebuilds on change)
```sh
flutter pub run build_runner watch --delete-conflicting-outputs
```

b. One-time Code Generation
```sh
flutter pub run build_runner build
```

### 3. Generate Assets (Using FlutterGen)
```sh
fluttergen -c .\pubspec.yaml
```

## ▶️ Run the App

```sh
flutter run
```
Specify device:
```sh
flutter run -d android    # Android
flutter run -d ios        # iOS (macOS only)
```

## 🛠️ Build the App
### Android
```sh
flutter build apk --release
```
or
```sh
flutter build appbundle --release
```

### iOS (macOS only):
```sh
flutter build ios --release
```

## 🚀 Deployment

## Android:
Upload `.apk` or `.aab` from `build/app/outputs/` to Google Play Console.

## iOS:
Open in Xcode and archive:
```sh
open ios/Runner.xcworkspace
```
Use Xcode Organizer to distribute via App Store.

## 🧱 Architecture
The Urolog app follows Clean Architecture using the MVVM (Model-View-ViewModel) pattern. It separates concerns into the following layers:
```bash
lib/
├── app/                      # Global configs, themes, exceptions, utils
├── database/           
│   ├── models/               # Shared models
│   └── services/             # Shared services like network, local storage 
├── features/
│   └── feature_name/
│       ├── data/             # API calls, DTOs, and data sources
│       ├── domain/           # Entities and repository interfaces
│       ├── presentation/     # UI, ViewModel, state classes
│       │   ├── views/        # Screens and widgets (View)
│       │   ├── viewmodels/   # State logic (ViewModel)
│       │   └── states/       # State classes (e.g., Loaded, Error)
├── shared/                   # Reusable widgets, extensions, themes
├── gen/                      # Auto-generated files
├── utils/                    # A utility folder for general-purpose helpers
├── main.dart                 # App entry point

```
### MVVM Breakdown
Model → `domain/` & `data/`: Defines business objects and data layer.

View → `presentation/views/`: Widgets and UI layouts.

ViewModel → `presentation/viewmodels/`: Holds UI logic and state using ChangeNotifier, Riverpod, Bloc, etc.

This separation improves testability, scalability, and maintainability.

## ✅ Contribution Before pushing changes:

```sh
flutter format .
flutter analyze
```
Please keep code clean, structured, and modular following the project architecture.

## 📄 License

**Copyright © 2025 PT Apbatech**

All rights reserved.

This software, including its source code, design, and documentation (hereinafter referred to as the "Software"), is the exclusive property of **PT Apbatech**. It is developed as an **in-house solution** and is **not open source**.

---

## ❌ Restrictions

The Software is intended to be used, distributed, and maintained **only by PT Apbatech**. No part of the Software may be:

- Copied
- Modified
- Merged
- Published
- Distributed
- Sublicensed
- Sold

by any individual or organization other than **PT Apbatech**.

Any of the following actions are **strictly prohibited**:

- ❌ Using the Software or its source code outside of PT Apbatech authorization.
- ❌ Redistributing the Software in any form.
- ❌ Modifying, reverse engineering, or creating derivative works.
- ❌ Commercial use without explicit written permission from Apbatech.

---

## ⚖️ Legal Notice

Any **unauthorized use**, distribution, modification, or reproduction of this Software or its components constitutes a **violation of intellectual property rights** and may lead to **legal action**.

All rights to **add**, **remove**, or **modify** any part of the Software are reserved solely by **PT Apbatech**.

---

## 📞 Contact

For licensing inquiries or permission requests, please contact:

**PT Apbatech**
🌐 Website: https://apbatech.com