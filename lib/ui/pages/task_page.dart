/// Pantalla principal: input para agregar, lista con toggle y eliminar.
/// Usa Provider para observar el TaskController.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../application/controllers/task_controller.dart';
import '../widgets/task_item.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Cargar datos cuando entra la vista
    Future.microtask(() => context.read<TaskController>().fetch());
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<TaskController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Tareas (Hexagonal + Provider)')),
      body: Column(
        children: [
          if (c.loading) const LinearProgressIndicator(minHeight: 2),

          if (c.error != null)
            MaterialBanner(
              content: Text(c.error!),
              backgroundColor: Colors.red.shade50,
              actions: [
                TextButton(
                  onPressed: () =>
                      ScaffoldMessenger.of(context).hideCurrentMaterialBanner(),
                  child: const Text('Cerrar'),
                ),
              ],
            ),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    decoration: const InputDecoration(
                      labelText: 'Nueva tarea',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTask(c),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () => _addTask(c),
                  child: const Text('Agregar'),
                ),
              ],
            ),
          ),

          const Divider(height: 0),

          Expanded(
            child: RefreshIndicator(
              onRefresh: c.fetch,
              child: ListView.builder(
                itemCount: c.tasks.length,
                itemBuilder: (_, i) {
                  final task = c.tasks[i];
                  return TaskItem(
                    task: task,
                    onToggle: c.toggle,
                    onDelete: (id) => _confirmDelete(context, c, id),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addTask(TaskController c) {
    final text = _ctrl.text;
    if (text.trim().isEmpty) return;
    c.add(text);
    _ctrl.clear();
  }

  /// 👇 Diálogo de confirmación antes de eliminar
  void _confirmDelete(BuildContext context, TaskController c, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Eliminar tarea'),
        content: const Text('¿Estás seguro de que deseas eliminar esta tarea?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Cancelar
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              c.delete(id);
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}
