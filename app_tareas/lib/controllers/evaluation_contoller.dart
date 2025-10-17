// Importa utilidades de Flutter (como ChangeNotifier)
import 'package:flutter/foundation.dart';
// Importa el modelo de datos de tareas
import '../models/evaluation.dart';

// Controlador que maneja la lista de tareas y la lógica
class TaskController extends ChangeNotifier {
  // Lista privada de tareas iniciales (5 de ejemplo)
  final List<Evaluation> _evaluations = [
    Evaluation(
      title: 'Revisar enunciado de evaluación',
      note: 'Sección B',
      due: DateTime.now().add(const Duration(days: 1)), // fecha límite mañana
    ),
    Evaluation(
      title: 'Subir rúbrica a Aula',
      done: true,
    ), // tarea ya completada
    Evaluation(title: 'Responder correos de alumnos'),
  ];

  // Texto para búsqueda
  String _query = '';
  // Filtro actual (todas, pendientes o completadas)
  EvaluationFilter _filter = EvaluationFilter.all;

  // ----- Lecturas (getters) -----

  // Devuelve la lista de tareas, pero como lista de solo lectura
  List<Evaluation> get tasks => List.unmodifiable(_evaluations);

  // Devuelve el texto de búsqueda actual
  String get query => _query;

  // Devuelve el filtro actual
  EvaluationFilter get filter => _filter;

  // Devuelve la lista de tareas filtradas por búsqueda y filtro
  List<Evaluation> get filtered {
    final q = _query.trim().toLowerCase(); // texto de búsqueda en minúsculas
    return _evaluations.where((t) {
      // Filtra por estado
      final byFilter = switch (_filter) {
        EvaluationFilter.all => true, // todas
        EvaluationFilter.pending => !t.done, // solo no completadas
        EvaluationFilter.done => t.done, // solo completadas
        EvaluationFilter.defeated =>
          t.due != null && t.due!.isBefore(DateTime.now()) && !t.done,

        // solo vencidas
        EvaluationFilter.overdue => throw UnimplementedError(),
      };
      // Filtra por coincidencia con el texto
      final byQuery =
          q.isEmpty ||
          t.title.toLowerCase().contains(q) ||
          (t.note?.toLowerCase().contains(q) ?? false);

      // La tarea pasa si cumple ambos filtros
      return byFilter && byQuery;
    }).toList();
  }

  // ----- Mutaciones (acciones que cambian datos) -----

  // Cambia el texto de búsqueda
  void setQuery(String value) {
    _query = value;
    notifyListeners(); // avisa a la interfaz de usuario (UI) que hubo un cambio, para que se vuelva a redibujar.
  }

  // Cambia el filtro de tareas
  void setFilter(EvaluationFilter f) {
    _filter = f;
    notifyListeners();
  }

  // Marca o desmarca una tarea como completada
  void toggle(Evaluation t, bool v) {
    t.done = v;
    notifyListeners();
  }

  // Agrega una nueva tarea al inicio de la lista
  void add(String title, {String? note, DateTime? due}) {
    _evaluations.insert(0, Evaluation(title: title, note: note, due: due));
    notifyListeners();
  }

  // Elimina una tarea de la lista
  void remove(Evaluation t) {
    _evaluations.remove(t);
    notifyListeners();
  }
}
