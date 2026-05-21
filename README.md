# Student Interaction & Learning App

A premium, state-of-the-art Flutter mobile application designed for student classroom interaction and study management. The app is crafted with modern typography, smooth micro-animations, vibrant glassmorphism aesthetics, and a clean **MVVM (Model-View-ViewModel)** architectural design.

---

## DEMO 

<img width="560" height="1026" alt="Untitled - May 21, 2026 at 10 38 42" src="https://github.com/user-attachments/assets/e995db81-1ea4-468b-95e3-2bb290ac281a" />




## 📱 Key Features

- **Interactive Dashboard (Home)**
  - Dynamic "Next Class" indicator reflecting homework completion statuses.
  - Interactive "Events" cards with favoriting/like triggers.
  - Contextual notification badge dynamically synced with unread notifications.

- **Weekly Calendar & Scheduler**
  - Horizontal week-view calendar syncing active student tasks.
  - Interactive hourly schedule slots that map scheduled classes dynamically.
  - Navigation links connecting task details directly to classroom portals.

- **Subjects, Homework & Library Center**
  - Tabbed library interface segregating subjects, assignments, and digital resources.
  - Dynamic progress indicators (e.g., tasks completed vs. pending).
  - Subject filters and sorting selectors.

- **Homework Detail View**
  - Smoothly animated duration counters.
  - Video tutorials checklist referencing lesson segments.
  - Interactive upload status trackers.

- **Live Virtual Classroom Portal**
  - Immersive video stream simulation.
  - Reactive call controls (microphone toggle, camera toggle, and hand-raise request indicator).
  - Real-time chat messages widget supporting dynamic text input.

- **Practice & Gesture Lab**
  - Drag-rotatable 3D stack cards supporting complex gestures and perspective transformations.
  - Smooth Hero transition animations.

---

## 🏗️ Architecture

The project implements a **Clean MVVM (Model-View-ViewModel)** structure, establishing a clear separation of concerns, testability, and scalability.

```
                  ┌──────────────────────┐
                  │  Presentation (UI)  │
                  └──────────┬───────────┘
                             │ (Watches State & Binds)
                             ▼
                  ┌──────────────────────┐
                  │      ViewModels      │
                  └──────────┬───────────┘
                             │ (Calls Contracts)
                             ▼
                  ┌──────────────────────┐
                  │ Domain (Interfaces)  │
                  └──────────┬───────────┘
                             │ (Implements)
                             ▼
                  ┌──────────────────────┐
                  │      Data Layer      │
                  └──────────────────────┘
```

- **Core Layer (`lib/core/`)**: Houses application constants, theme systems, typography scalers (`AppStyle`), and the central routing tree (`AppRouter`).
- **Data Layer (`lib/data/`)**: Comprises entity data models and concrete repository implementations supplying mock records with simulated network delays.
- **Domain Layer (`lib/domain/`)**: Declares the repository contracts (interfaces) ensuring the business logic remains independent of any specific data source.
- **Presentation Layer (`lib/presentation/`)**: Contains ViewModels utilizing `ChangeNotifier` and the corresponding Views (Screens) and Widgets.

---

## 📁 Directory Structure

```text
lib/
├── core/
│   ├── constants/       # Global colors and utility library exports
│   ├── navigation/      # GoRouter route declarations
│   └── theme/           # Layout scalers and global AppStyle definitions
├── data/
│   ├── models/          # Entity data structures (Class, Homework, Chat, etc.)
│   └── repositories/    # Concrete data repositories supplying mock lists
├── domain/
│   └── repositories/    # Abstract interfaces defining data contracts
├── presentation/
│   ├── viewmodels/      # ChangeNotifier providers orchestrating UI state
│   ├── views/           # Views separated by feature folders (home, schedule, etc.)
│   └── widgets/         # Shared presentation widgets
└── main.dart            # Application bootstrapper and dependency injection (MultiProvider)
```

---

## ⚡ Getting Started

### Prerequisites

- Flutter SDK: `>=3.3.0` (Verified on Flutter `3.41.7`)
- Dart SDK: `>=3.0.0` (Verified on Dart `3.11.5`)

### Installation & Run

1. Clone this repository to your local workspace:
   ```bash
   git clone <repository-url>
   ```

2. Fetch all package dependencies:
   ```bash
   flutter pub get
   ```

3. Run the development server or deploy onto a local emulator:
   ```bash
   flutter run
   ```

---

## 🛠️ Tech Stack & Packages

- **State Management & Dependency Injection**: `provider` (MultiProvider)
- **Routing**: `go_router`
- **Animations**: `flutter_animate` & `lottie`
- **Utility & Layout helpers**: `gap` & `intl` (date formatting)
- **Icons & Material Design**: Standard Google `MaterialIcons`

---

## 🎨 Theme & Responsiveness

The application implements a custom responsive scaler (`AppStyle`) that monitors screens and dynamically scales typographic heights, padding/margins (`insets`), and icons relative to standard layout boundaries (ranging from 360dp to 1024dp).
All primary styling coordinates are defined in [app_colors.dart](file:///d:/Flutter/Practice/students_interaction_app/lib/core/constants/app_colors.dart) and [app_style.dart](file:///d:/Flutter/Practice/students_interaction_app/lib/core/theme/app_style.dart).
