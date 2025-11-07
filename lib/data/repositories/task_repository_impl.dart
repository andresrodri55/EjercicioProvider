/// Implementación del puerto TaskRepository usando el DataSource en memoria.
/// Es un Adaptador de salida (Driven Adapter).
import '../../core/models/task.dart';
import '../../core/repositories/task_repository.dart';
import '../datasources/memory_task_datasource.dart';

class TaskRepositoryImpl implements TaskRepository {
  final MemoryTaskDataSource dataSource;
  TaskRepositoryImpl(this.dataSource);

  @override
  Future<List<Task>> getTasks() => dataSource.getAll();

  @override
  Future<Task> addTask(String title) => dataSource.create(title);

  @override
  Future<Task> toggleDone(String id) => dataSource.toggle(id);
}