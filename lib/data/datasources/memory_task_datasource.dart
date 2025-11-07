import 'package:flutter/foundation.dart';
import '../../core/models/task.dart';

class MemoryTaskDataSource {
  final List<Task> _storage = [
    Task(id: '1', title: 'Aprender Provider', done: false),
    Task(id: '2', title: 'Repasar Hexagonal', done: true),
  ];

  int _nextId = 3; // 👈 comienza desde 3 (porque ya hay dos tareas)

  Future<List<Task>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_storage);
  }

  Future<Task> create(String title) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final newTask = Task(id: _nextId.toString(), title: title, done: false);
    _nextId++; // 👈 incrementa secuencialmente
    _storage.add(newTask);
    if (kDebugMode) print('[MemoryDS] creada: ${newTask.id} (${newTask.title})');
    return newTask;
  }

  Future<Task> toggle(String id) async {
    await Future.delayed(const Duration(milliseconds: 120));
    final i = _storage.indexWhere((t) => t.id == id);
    if (i == -1) throw StateError('Tarea no encontrada');
    final toggled = _storage[i].copyWith(done: !_storage[i].done);
    _storage[i] = toggled;
    return toggled;
  }

  Future<void> delete(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _storage.removeWhere((t) => t.id == id);
    if (kDebugMode) print('[MemoryDS] eliminada tarea id=$id');
  }
}
