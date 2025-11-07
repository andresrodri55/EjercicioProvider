import 'package:flutter/material.dart';
import '../../core/models/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final ValueChanged<String> onToggle;
  final ValueChanged<String> onDelete; // 👈 nuevo callback

  const TaskItem({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: task.done,
        onChanged: (_) => onToggle(task.id),
      ),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.done ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text('ID: ${task.id}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => onDelete(task.id),
          ),
          Icon(
            task.done ? Icons.check_circle : Icons.radio_button_unchecked,
          ),
        ],
      ),
    );
  }
}
