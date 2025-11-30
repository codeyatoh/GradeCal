# GradeCalc

GradeCalc is a beautiful, modern grade calculator application built with Flutter. It allows students to easily calculate their General Weighted Average (GWA) using either percentage grades or direct 1.0-5.0 grading scales.

## Features

- **Dual Mode Calculation**: Switch between Percentage (0-100) and Direct Grade (1.0-5.0) modes.
- **Dynamic Subject List**: Add as many subjects as you need.
- **Real-time Validation**: Ensures valid inputs for units and grades.
- **Detailed Results**: View your GWA and a breakdown of weighted points per subject.
- **Philippine Grading Scale**: Built-in reference to the standard PH grading scale.
- **Beautiful UI**: Clean, responsive design with smooth animations.

## Tech Stack

- **Framework**: Flutter (Dart)
- **Styling**: Custom Theme (Tailwind-inspired colors), Google Fonts (Poppins, Pacifico)
- **Icons**: Lucide Icons
- **State Management**: Standard Flutter State (`setState`)

## Folder Structure

```
lib/
├── main.dart           # Entry point
├── models/             # Data models (Subject, GradeResult)
├── screens/            # App screens (Calculator, Results)
├── theme/              # App styling and colors
├── utils/              # Calculation logic
└── widgets/            # Reusable UI components
```

## Installation & Running

1.  **Prerequisites**: Ensure you have [Flutter](https://flutter.dev/docs/get-started/install) installed.
2.  **Clone/Download**: Get the project code.
3.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
4.  **Run the App**:
    ```bash
    flutter run
    ```
5.  **Build APK (Android)**:
    ```bash
    flutter build apk
    ```
