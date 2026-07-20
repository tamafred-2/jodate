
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

# 📥 Local Installation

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

- [ ] Flutter project setup
- [ ] SQLite database
- [ ] Birthday CRUD
- [ ] Countdown dashboard
- [ ] Calendar view
- [ ] Local notifications
- [ ] Wish generator
- [ ] JSON Import / Export
- [ ] CSV Import / Export
- [ ] Material 3 UI
- [ ] Dark mode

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
