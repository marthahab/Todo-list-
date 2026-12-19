import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/models/task.dart';
import 'package:todo_app/providers/task_provider.dart';
import 'package:todo_app/routes/app_routes.dart';
import 'package:todo_app/utils/format_date.dart';

class TaskTile extends StatelessWidget {
  final Task task;

  const TaskTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: task.isDone
            ? scheme.surfaceContainerHighest
            : scheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: () =>
            Navigator.pushNamed(context, AppRoutes.todoDetail(task.id)),
        leading: Checkbox(
          value: task.isDone,
          onChanged: (_) => context.read<TaskProvider>().toggleTask(task.id),
        ),
        title: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 300),
          style: TextStyle(
            fontSize: task.isDone ? 15 : 17,
            color: task.isDone ? scheme.outline : scheme.onPrimaryContainer,
            decoration: task.isDone ? TextDecoration.lineThrough : null,
          ),
          child: Text(task.title),
        ),
        subtitle: task.dueDate == null
            ? null
            : Text('Due ${formatDate(task.dueDate!)}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: () => context.read<TaskProvider>().removeTask(task.id),
        ),
      ),
    );
  }
}
