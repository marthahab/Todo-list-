class Task {
  final String id;
  final String title;
  final String note;
  final DateTime? dueDate;
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    this.note = '',
    this.dueDate,
    this.isDone = false,
  });

  Task copyWith({
    String? title,
    String? note,
    DateTime? dueDate,
    bool clearDueDate = false,
    bool? isDone,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      note: note ?? this.note,
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      isDone: isDone ?? this.isDone,
    );
  }
}
