import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/models/task.dart';
import 'package:todo_app/providers/task_provider.dart';
import 'package:todo_app/utils/format_date.dart';

class TodoDetailScreen extends StatefulWidget {
  final String? todoId;

  const TodoDetailScreen({super.key, this.todoId});

  @override
  State<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends State<TodoDetailScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;
  Task? _existing;
  DateTime? _dueDate;

  bool get _isNew => widget.todoId == null;
  bool get _notFound => !_isNew && _existing == null;
  bool get _canSave => _titleController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (widget.todoId != null) {
      _existing = context.read<TaskProvider>().getById(widget.todoId!);
    }
    _titleController = TextEditingController(text: _existing?.title ?? '');
    _noteController = TextEditingController(text: _existing?.note ?? '');
    _dueDate = _existing?.dueDate;
    _titleController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => _dueDate = picked);
    }
  }

  void _save() {
    final provider = context.read<TaskProvider>();
    final title = _titleController.text.trim();
    final note = _noteController.text.trim();
    final existing = _existing;

    if (existing == null) {
      provider.addTask(title: title, note: note, dueDate: _dueDate);
    } else {
      provider.updateTask(
        existing.copyWith(
          title: title,
          note: note,
          dueDate: _dueDate,
          clearDueDate: _dueDate == null,
        ),
      );
    }
    Navigator.pop(context);
  }

  void _delete() {
    final existing = _existing;
    if (existing != null) {
      context.read<TaskProvider>().removeTask(existing.id);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    if (_notFound) {
      return Scaffold(
        appBar: AppBar(title: const Text('Todo')),
        body: const Center(child: Text('Todo not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(_isNew ? 'New Todo' : 'Edit Todo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _titleController,
            autofocus: _isNew,
            decoration: const InputDecoration(
              labelText: 'Title *',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _noteController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Note (optional)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today),
                  label: Text(
                    _dueDate == null
                        ? 'Add due date'
                        : 'Due ${formatDate(_dueDate!)}',
                  ),
                ),
              ),
              if (_dueDate != null)
                IconButton(
                  tooltip: 'Remove due date',
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _dueDate = null),
                ),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _canSave ? _save : null,
            child: const Text('Save'),
          ),
          if (!_isNew) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _delete,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete'),
            ),
          ],
        ],
      ),
    );
  }
}
