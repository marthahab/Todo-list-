import 'package:material_ui/material_ui.dart';
import 'package:todo_app/screens/add_task_screen.dart';
import 'package:todo_app/screens/home_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String addTask = '/add';

  static Map<String, WidgetBuilder> get routes => {
    home: (_) => const HomeScreen(),
    addTask: (_) => const AddTaskScreen(),
  };
}
