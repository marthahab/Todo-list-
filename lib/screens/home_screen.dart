import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/providers/task_provider.dart';
import 'package:todo_app/widgets/task_tile.dart';
import 'package:todo_app/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = context.watch<TaskProvider>().tasks;

    return Scaffold(
      appBar: AppBar(title: const Text('My Tasks')),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: tasks.isEmpty
            ? const Center(key: ValueKey('empty'), child: Text('No tasks yet'))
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
        onPressed: () => Navigator.pushNamed(context, AppRoutes.addTask),
        child: const Icon(Icons.add),
      ),
    );
  }
}
