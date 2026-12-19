import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/providers/task_provider.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/widgets/task_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskProvider>().tasks;

    return Scaffold(
      appBar: AppBar(title: const Text('My Todos')),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: tasks.isEmpty
            ? Center(
                key: const ValueKey('empty'),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('No todos yet'),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.newTodo),
                      child: const Text('Add your first todo'),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                key: const ValueKey('list'),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return TaskTile(key: ValueKey(task.id), task: task);
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.newTodo),
        child: const Icon(Icons.add),
      ),
    );
  }
}
