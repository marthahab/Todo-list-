# To-Do List App

A two-screen to-do list app built with Flutter and Dart. It has a list screen and a detail screen, with path-based routes, shared state, and small animations.

## Screens

| Screen | Route | What it does |
| --- | --- | --- |
| Todo List | `/` | Shows all todos with title, checkbox, and due date (if set). Done todos are struck through. Tap a todo to open it, use the delete icon to remove it, and use `+` to add one. An empty list shows a message and an "Add your first todo" button. |
| Todo Detail | `/todo/:id` and `/todo/new` | Edit or create a todo: title (required), note (optional), due date (optional, `showDatePicker`). Save is disabled while the title is empty. Existing todos have a Delete button. An id that does not exist shows "Todo not found". |


## Run it

```
flutter pub get
flutter run -d chrome 

```Flutter opens the app in Chrome on a random local port. To see the "Todo not found" page, add /#/todo/999 to the address Chrome shows, for example http://localhost:<port>/#/todo/999.

Todos are kept in memory only, so they reset when the app closes.

## AI usage

**Tool used:** Claude (Anthropic), in a chat conversation.

**What AI was used for:**
- Explaining Flutter and Dart concepts: `StatelessWidget` vs `StatefulWidget`, `Scaffold`, `super.key`, `Provider` with `watch` and `read`, named routes and `onGenerateRoute`, and implicit animations.
- Suggesting the folder structure and an order of work, one step at a time.
- Writing the first version of the app's code, and updating it when the spec became more detailed.
- Drafting this README.

**Justification: I used it as a tutor to learn how each part works and to speed up typing, and I built the app one step at a time so I could understand each piece. The AI-written code was not accepted blindly. I ran it, tested it, and corrected mistakes.  

## Author

Martha Habtamu