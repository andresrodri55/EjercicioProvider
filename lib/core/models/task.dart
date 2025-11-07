/// Modelo de dominio (Entidad) independiente de Flutter y paquetes.
/// Representa una Tarea inmutable con copyWith para cambios controlados.
/// Modelo de dominio (Entidad) independiente de Flutter y paquetes.
/// Representa una Tarea inmutable con copyWith para cambios controlados.
class Task {
  final String id;
  final String title;
  final bool done;

  const Task({
    required this.id,
    required this.title,
    required this.done,
  });

  Task copyWith({String? id, String? title, bool? done}) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      done: done ?? this.done,
    );
  }
}