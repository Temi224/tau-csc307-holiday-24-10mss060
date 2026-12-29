# App 1: Student Digital ID & Profile Card

A clean, responsive Flutter digital student profile screen styled with the faculty's color, supporting both Light Mode and Dark Mode.

## Core Features

- **Digital Student ID Card**: Displays profile avatar (`CircleAvatar`), full name, matriculation number, department, academic level, and active status badge.
- **Bio & Academic Information**: Presents a short bio card alongside structured academic details (Matriculation Number, Department, Academic Level).
- **Interactive Contact Section**: Lists Email, Phone, and GitHub handle using `ListTile` inside custom-styled `Card` widgets (`ContactCard`), with tap-to-open support via `url_launcher`.
- **Light & Dark Mode Toggle**: Includes a `Switch` in the `AppBar` to dynamically toggle between Light Mode and Dark Mode using `ThemeData` and `ColorScheme.fromSeed(seedColor: Colors.blue, ...)`.
- **Responsive Layout**: Uses `SingleChildScrollView` with a centered, width-constrained layout (`ConstrainedBox` with `maxWidth: 520`) so the profile screen adapts cleanly across mobile, tablet, and desktop screens.

## Key Widgets & Concepts

- `Scaffold` & `AppBar`
- `Column` & `Row`
- `Container` & `Card`
- `CircleAvatar`
- `ListTile`
- `SingleChildScrollView`
- `ThemeData` & `Switch`

## Screenshots

### Light Mode
![Light Mode](screenshots/light.png)

### Dark Mode
![Dark Mode](screenshots/dark.png)

## Getting Started

```bash
cd app1_profile_card
flutter pub get
flutter run
```

To run widget tests:

```bash
flutter test
```
