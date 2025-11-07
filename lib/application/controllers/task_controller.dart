import 'package:flutter/foundation.dart';
import '../../core/models/task.dart';
import '../../core/usecases/add_task.dart';
import '../../core/usecases/get_tasks.dart';
import '../../core/usecases/toggle_task.dart';

class TaskController extends ChangeNotifier {
  final GetTasks _getTasks;
  final AddTask _addTask;
  final ToggleTask _toggleTask;

  TaskController({
    required GetTasks getTasks,
    required AddTask addTask,
    required ToggleTask toggleTask,
  })  : _getTasks = getTasks,
        _addTask = addTask,
        _toggleTask = toggleTask;

  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  bool _loading = false;
  bool get loading => _loading;

  String? _error;
  String? get error => _error;

  Future<void> fetch() async {
    _setLoading(true);
    _setError(null);
    try {
      _tasks = await _getTasks();
    } catch (e) {
      _setError('Error al cargar: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> add(String title) async {
    _setError(null);
    try {
      final created = await _addTask(title);
      _tasks = [..._tasks, created];
      notifyListeners();
    } catch (e) {
      _setError('No se pudo agregar: $e');
    }
  }

  Future<void> toggle(String id) async {
    _setError(null);
    try {
      final updated = await _toggleTask(id);
      _tasks = _tasks.map((t) => t.id == id ? updated : t).toList();
      notifyListeners();
    } catch (e) {
      _setError('No se pudo cambiar estado: $e');
    }
  }

  /// 👇 Nuevo método para eliminar
  Future<void> delete(String id) async {
    _setError(null);
    try {
      _tasks.removeWhere((t) => t.id == id);
      notifyListeners();
    } catch (e) {
      _setError('No se pudo eliminar: $e');
    }
  }

  void _setLoading(bool v) {
    _loading = v;
    notifyListeners();
  }

  void _setError(String? msg) {
    _error = msg;
    notifyListeners();
  }
}

