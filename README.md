
# Jodate

> A modern, privacy-focused cross-platform birthday reminder application built with Flutter, designed to help users remember birthdays with offline notifications, portable backups, and optional cloud synchronization.

![Status](https://img.shields.io/badge/status-active%20development-brightgreen)
![Platform](https://img.shields.io/badge/platform-cross--platform-02569B?logo=flutter&logoColor=white)
![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)
![SQLite](https://img.shields.io/badge/Database-SQLite-003B57?logo=sqlite&logoColor=white)
![Drift](https://img.shields.io/badge/ORM-Drift-5C6BC0)
![Riverpod](https://img.shields.io/badge/State-Riverpod-00B4AB)
![Hive](https://img.shields.io/badge/Storage-Hive-F9A825)
![Supabase](https://img.shields.io/badge/Cloud-Supabase-3ECF8E?logo=supabase&logoColor=white)
---

# 📖 Overview

Jodate is a local-first birthday reminder application built with Flutter. Every core feature works without creating an account or connecting to the internet. Users can manage birthdays, receive yearly reminders, generate birthday wishes, and back up their data locally.

Cloud features are introduced later as an **optional enhancement**, allowing users to sign in with Google and securely back up or restore their data without changing the offline-first experience.

---

# 📥 Download (BETA)

You can download and run Jodate directly on your devices:

| Platform | How to get it |
| :--- | :--- |
| 📱 Android | [Download the APK](app-release.apk) |
| 💻 Windows | [Download the ZIP](jodate-windows.zip) |
| 🌐 Web (any device) | Use the web version (coming soon) |
| 🍎 iPhone / iPad / Mac | Use the web version (coming soon) |
| 🐧 Linux | Use the web version or build from source |

### 📱 Android
[Download Jodate for Android (APK)](app-release.apk) (Note: Requires the compiled `app-release.apk` to be in the project root folder. Clicking this link on your phone downloads the app installer directly).

**Android Installation Steps:**
1. Click the download link above on your Android phone.
2. Open the downloaded `.apk` file.
3. If prompted by your device, allow installing applications from your browser or file manager ("Allow from this source").
4. Select **Install**, open the app, and enjoy Jodate!

### 💻 Windows Desktop
[Download Jodate for Windows (ZIP)](jodate-windows.zip)

**Windows Installation Steps:**
1. Click the download link above and save the ZIP file.
2. Right-click the downloaded `jodate-windows.zip` and select **Extract All...**
3. Open the extracted folder and double-click `jodate.exe` to launch the app.
4. If Windows SmartScreen appears, click **More info** → **Run anyway** (the app is unsigned, which is normal for beta releases).

🌐 Web — iPhone, iPad, Mac, Linux & everything else
Open Jodate in your browser — no install needed, works on any device with a modern browser (coming soon).

🍎 macOS / 🐧 Linux (native)
Native desktop builds are supported by the codebase but not distributed yet (they must be compiled on their own platform). Use the web version above, or build from source:

---

# 🛠️ Build from Source

## ⚙️ Prerequisites

- Flutter SDK 3.x+
- Dart SDK
- Git
- Android Studio or VS Code

## ⚡ Setup

```bash
git clone <repository-url>
cd jodate
flutter pub get
flutter run
```

---

## 🏗️ Architecture

```text
UI (Flutter)
      │
Riverpod
      │
Repositories
      │
SQLite (Drift)
      ├── Local Notifications
      └── JSON / CSV Backup

Future (Milestone 2)
      │
Google Sign-In
      │
Supabase Auth
      │
Cloud Backup & Restore
```

---

## 🛠️ Tech Stack

- Flutter
- Dart
- Drift + SQLite
- Riverpod
- Hive
- flutter_local_notifications
- Supabase (Milestone 2)

---

## 🚀 Features & Capabilities

### 🎂 Birthday Management
- Add, edit and delete birthdays
- Favorite contacts
- Age calculation
- Zodiac signs
- Notes and relationship labels

### 🔔 Notifications
- Birthday reminders
- 1 day before
- 7 days before
- Custom reminder time
- Yearly recurring notifications

### 📂 Backup & Recovery

#### Local Backup (Milestone 1)
- JSON Export
- JSON Import
- CSV Export
- CSV Import
- No login required

#### Cloud Backup (Milestone 2)
- Optional Google Sign-In
- Secure cloud backup
- Restore on a new device
- Automatic backup
- Multiple device support

> Users who never sign in can continue using every core feature. Cloud backup is completely optional.

---

## 📁 Project Structure

```text
jodate/
├── assets/
├── lib/
│   ├── app/
│   ├── core/
│   ├── features/
│   ├── shared/
│   └── main.dart
├── test/
└── pubspec.yaml
```

---

# 📅 Roadmap

## 🎯 Milestone 1 — Offline MVP

Goal: Deliver a fully functional birthday reminder app that works entirely offline.

- [x] Flutter project setup
- [x] SQLite database
- [x] Birthday CRUD
- [x] Countdown dashboard
- [x] Calendar view
- [x] Local notifications
- [x] Wish generator
- [x] JSON Import / Export
- [x] CSV Import / Export
- [x] Material 3 UI
- [x] Dark mode

---

## ☁️ Milestone 2 — User Accounts & Cloud Backup

Goal: Add optional cloud backup without requiring users to create an account.

- [ ] Google Sign-In
- [ ] Supabase Authentication
- [ ] Cloud Backup
- [ ] Restore Backup
- [ ] Automatic Backup
- [ ] Backup status page

---

## 🔄 Milestone 3 — Multi-device Sync

- [ ] Real-time synchronization
- [ ] Sync status
- [ ] Conflict resolution
- [ ] Background sync

---

## ✨ Milestone 4 — Smart Features

- [ ] AI birthday wishes
- [ ] Gift suggestions
- [ ] Home widgets
- [ ] Anniversary reminders

---

## 🌍 Milestone 5 — Social Features

- [ ] Shared family calendars
- [ ] Shared birthdays
- [ ] Event invitations

---

# 💡 Inspiration & Milestone

Jodate was created to prove that a modern mobile application can provide an excellent user experience without forcing users to create an account. The first milestone focuses on privacy and offline reliability, while later milestones gradually introduce optional cloud services for users who want seamless backups and multi-device access.

---

## 📄 License

MIT License
