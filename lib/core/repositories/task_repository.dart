/// Puerto (interfaz) del repositorio según Arquitectura Hexagonal.
/// El dominio define QUÉ necesita, no CÓMO se implementa.
/// Puerto (interfaz) del repositorio según Arquitectura Hexagonal.
/// El dominio define QUÉ necesita, no CÓMO se implementa.
import '../models/task.dart';

abstract class TaskRepository {
  Future<List<Task>> getTasks();
  Future<Task> addTask(String title);
  Future<Task> toggleDone(String id);
}
