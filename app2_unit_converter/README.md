# App 2: Smart Unit & CGPA Calculator

A two-tab Flutter student utility app for quick unit conversions and dynamic GPA/CGPA calculation with form input validation.

## Core Features

- **Tab 1 — Unit Converter**: Supports conversion across 3 categories:
  - **Temperature**: Celsius (°C) and Fahrenheit (°F)
  - **Length**: Metres (m), Centimetres (cm), and Feet (ft)
  - **Weight**: Kilograms (kg) and Pounds (lb)
- **Tab 2 — Quick CGPA Calculator**:
  - Add courses with course code, credit units, and grade (`A`–`F` on a 5.0 scale).
  - Dynamically computes total credits, semester GPA, and cumulative CGPA.
  - Supports removing individual course entries.
- **Input Validation**: Prevents empty fields, negative credit units, and non-numeric input crashes using `Form` validation and `TextEditingController`.

## Key Widgets & Concepts

- `StatefulWidget`
- `TextEditingController`
- `DropdownButton` / `SegmentedButton`
- `TabBar` & `TabBarView`
- `Form` & `TextFormField` validation

## Screenshots

![Screenshot 1](screenshots/1.png)
![Screenshot 2](screenshots/2.png)
![Screenshot 3](screenshots/3.png)
![Screenshot 4](screenshots/4.png)

## Getting Started

```bash
cd app2_unit_converter
flutter pub get
flutter run
```

To run widget tests:

```bash
flutter test
```
