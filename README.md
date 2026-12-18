# To-Do List App

A two-screen to-do list app built with Flutter and Dart for a course assignment on theme setting, routing, animation, state management, and navigation.

## Features

- Home screen with the task list, and an Add Task screen
- Add, tick off, and delete tasks
- Animated task tiles and a fade between the empty message and the list




## Run it

```
flutter pub get
flutter run -d chrome
```

Tasks are kept in memory only, so they reset when the app closes.

## AI usage

**Tool used:** Claude (Anthropic), in a chat conversation.

**What AI was used for:**
- Explaining Flutter and Dart concepts: `StatelessWidget` vs `StatefulWidget`, `Scaffold`, `super.key`, `Provider` with `watch` and `read`, named routes, and implicit animations.
- Suggesting the folder structure and an order of work, one step at a time.
- Writing the first version of the code for the theme, `Task` model, `TaskProvider`, both screens, `TaskTile`, and the routes file.
- Helping me read error messages and fix problems such as a wrong import, a missing `return` statement and brackets, and a missing floating action button.
- Drafting this README.

**What I did myself:** set up Flutter and the project, created the folders and files, entered and connected the code in each step, ran and tested the app after every step, fixed the errors that came up, and checked the final behaviour against the assignment requirements.

Justification:  I used it as a tutor to learn how each part works and I chose to build the app one step at a time so I could understand each piece. The AI-written code was not accepted blindly. I ran it, tested it, and corrected mistakes. I can explain how each part of the app works.

## Author

Martha Habtamu