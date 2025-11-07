/// Caso de uso: agregar una tarea.
/// Valida entrada sencilla y delega en el repositorio.
import '../models/task.dart';
import '../repositories/task_repository.dart';

class AddTask {
  final TaskRepository repository;
  AddTask(this.repository);

  Future<Task> call(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('El título no puede estar vacío');
    }
    return repository.addTask(trimmed);
  }
}