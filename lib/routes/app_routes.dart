import 'package:material_ui/material_ui.dart';
import 'package:todo_app/screens/home_screen.dart';
import 'package:todo_app/screens/todo_detail_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String newTodo = '/todo/new';

  static String todoDetail(String id) => '/todo/$id';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? home);
    final segments = uri.pathSegments;

    if (segments.length == 2 && segments[0] == 'todo') {
      if (segments[1] == 'new') {
        return _page(settings, const TodoDetailScreen());
      }
      return _page(settings, TodoDetailScreen(todoId: segments[1]));
    }

    return _page(settings, const HomeScreen());
  }

  static MaterialPageRoute<dynamic> _page(
    RouteSettings settings,
    Widget screen,
  ) {
    return MaterialPageRoute(settings: settings, builder: (_) => screen);
  }
}
