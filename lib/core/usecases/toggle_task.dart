/// Caso de uso: alternar estado "done" de una tarea.
/// Caso de uso: alternar estado "done" de una tarea.
import '../models/task.dart';
import '../repositories/task_repository.dart';

class ToggleTask {
  final TaskRepository repository;
  ToggleTask(this.repository);

  Future<Task> call(String id) => repository.toggleDone(id);
}
