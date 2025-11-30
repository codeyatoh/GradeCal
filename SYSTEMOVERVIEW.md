# System Overview

This document explains how the GradeCalc frontend is structured and how the application flows.

## Architecture

The app follows a simple, widget-based architecture typical of Flutter applications. It uses a "lifted state" approach where the main state (subjects, calculation results) is managed in the top-level `AppScaffold` (in `main.dart`) or passed down via callbacks.

## Folder Breakdown

- **`lib/main.dart`**: The heart of the app. It sets up the `MaterialApp`, applies the theme, and manages the high-level navigation between the Calculator and Results views.
- **`lib/screens/`**:
  - **`calculator_screen.dart`**: The input screen. Handles adding/removing subjects and toggling modes.
  - **`results_screen.dart`**: Displays the computed GWA and subject breakdown.
- **`lib/widgets/`**: Contains reusable UI parts like `SubjectRow` (input fields), `ModeToggle` (switch buttons), and `GradeLegend` (reference table).
- **`lib/models/`**: Defines the data structures (`Subject` object).
- **`lib/utils/`**: Contains the math logic (`grade_calculator.dart`) for converting grades and computing the average.
- **`lib/theme/`**: Centralized styling file (`app_theme.dart`) defining colors and text styles to ensure consistency.

## System Flow

1.  **Splash Screen**:

    - On launch, `SplashScreen` is shown.
    - After a set delay (4 seconds), `main.dart` switches the view to the Calculator.

2.  **Calculator Screen (Input)**:

    - User lands here.
    - **Action**: User adds subjects, inputs units and grades.
    - **Action**: User toggles between "Percentage" and "Direct Grade" modes.
    - **Action**: User clicks "Calculate GWA".
    - **Logic**: The app validates inputs. If valid, it calculates the GWA using `utils/grade_calculator.dart`.

3.  **Results Screen (Output)**:
    - The app navigates to this screen with the calculation results.
    - **Display**: Shows the final GWA and a list of subjects with their equivalent grades.
    - **Action**: User clicks "Back" to return to the Calculator screen to edit or add more subjects.

## Component Connection

- `main.dart` acts as the controller. It holds the `_view` state (`'calculator'` or `'results'`).
- When `CalculatorScreen` triggers `onCalculate`, it calls a function in `main.dart` which updates the state to show `ResultsScreen`.
- When `ResultsScreen` triggers `onBack`, `main.dart` updates the state to show `CalculatorScreen` again.

This simple flow ensures that data is preserved when switching back and forth, as the `subjects` list is kept in the parent widget's state.
