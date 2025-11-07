/// Caso de uso: obtener todas las tareas.
/// Orquesta el repositorio sin saber detalles de infraestructura.
/// Caso de uso: obtener todas las tareas.
import '../models/task.dart';
import '../repositories/task_repository.dart';

class GetTasks {
  final TaskRepository repository;
  GetTasks(this.repository);

  Future<List<Task>> call() => repository.getTasks();
}
