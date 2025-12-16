# Habit Tracker

A Flutter-based mobile application for tracking daily habits. This project is built with a focus on a clean architecture and clear separation of concerns.

## How to Run

1.  Make sure you have the Flutter SDK installed.
2.  Clone this repository.
3.  Run `flutter pub get` to install the dependencies.
4.  Run `flutter run` to start the application on a connected device or emulator.

## Project Structure

The project follows a feature-driven architecture, with a clear separation between the UI, business logic, and data layers.

```
lib/
├── model/
│   └── habit.dart
├── service/
│   └── storage_service.dart
├── view/
│   ├── home_screen.dart
│   └── habit_detail_screen.dart
├── view_model/
│   └── habits_view_model.dart
└── main.dart
```

-   **model/**: Contains the data models for the application.
-   **service/**: Contains services that interact with external resources, such as local storage.
-   **view/**: Contains the UI widgets and screens.
-   **view_model/**: Contains the business logic and state for the views.
-   **main.dart**: The entry point of the application.

## Screens

### Home Screen

The `HomeScreen` is the main screen of the application. It displays a list of all the habits, a progress bar for the day, and a button to add new habits.

-   **Habit List**: Displays a list of all the habits, with a checkbox to mark them as complete for the day.
-   **Progress Bar**: Shows the progress of habit completion for the day.
-   **Add Habit**: A dialog to add a new habit.

### Habit Detail Screen

The `HabitDetailScreen` is opened when a habit is tapped on the `HomeScreen`. It displays the details of the habit. The 7-day history is currently a placeholder and not fully functional as the focus of recent changes was on daily habit tracking.

## Model

The `Habit` model is the core data model for the application.

```dart
class Habit {
  String id;
  String name;
  DateTime creationDate;
  bool isCompleted;
}
```

-   **id**: A unique identifier for the habit.
-   **name**: The name of the habit.
-   **creationDate**: The date the habit was created.
-   **isCompleted**: A boolean indicating if the habit has been completed for the current day.

## State Management

This project uses the `provider` package for state management. `ChangeNotifier` and `ChangeNotifierProvider` are used to manage the state of the application.

-   **`HabitsViewModel`**: A `ChangeNotifier` class that holds the business logic and state for the application. It exposes the list of habits, the number of completed habits, and methods to add and update habits.
-   **`ChangeNotifierProvider`**: Used at the root of the application to provide the `HabitsViewModel` to the rest of the widget tree.
-   **`Consumer`**: Used in the UI to listen for changes in the `HabitsViewModel` and rebuild the UI accordingly.

The `provider` package was chosen because it is simple, easy to use, and well-suited for the needs of this application. It allows for a clean separation of concerns between the UI and the business logic.