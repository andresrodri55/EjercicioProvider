import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ✅ IMPORTS RELATIVOS (desde /lib)
import 'core/usecases/add_task.dart';
import 'core/usecases/get_tasks.dart';
import 'core/usecases/toggle_task.dart';
import 'data/datasources/memory_task_datasource.dart';
import 'data/repositories/task_repository_impl.dart';
import 'application/controllers/task_controller.dart';
import 'ui/pages/task_page.dart';

void main() {
  // 1) Data (infra concreta)
  final dataSource = MemoryTaskDataSource();
  final repository = TaskRepositoryImpl(dataSource);

  // 2) Casos de uso (core)
  final getTasks = GetTasks(repository);
  final addTask = AddTask(repository);
  final toggleTask = ToggleTask(repository);

  // 3) Controller (estado con Provider)
  final controller = TaskController(
    getTasks: getTasks,
    addTask: addTask,
    toggleTask: toggleTask,
  );

  runApp(MyApp(controller: controller));
}

class MyApp extends StatelessWidget {
  final TaskController controller;
  const MyApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TaskController>.value(
      value: controller,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Hexagonal + Provider Demo',
        theme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          useMaterial3: true,
        ),
        home: const TaskPage(),
      ),
    );
  }
}


