import 'package:app_tareas/controllers/evaluation_contoller.dart';
import 'package:app_tareas/utils/date_utils.dart';
import 'package:app_tareas/widgets/evaluationWidgets/empty_state.dart';
import 'package:app_tareas/widgets/evaluationWidgets/filter_chips_row.dart';
import 'package:app_tareas/widgets/evaluationWidgets/filter_menu_button.dart';
import 'package:app_tareas/widgets/evaluationWidgets/new_evaluation_fab.dart';
import 'package:app_tareas/widgets/evaluationWidgets/search_field.dart';
import 'package:app_tareas/widgets/evaluationWidgets/evaluation_list_view.dart';
import 'package:flutter/material.dart';

class EvaluationScreen extends StatefulWidget {
  const EvaluationScreen({super.key});

  @override
  State<EvaluationScreen> createState() => _EvaluationScreenState();
}

class _EvaluationScreenState extends State<EvaluationScreen> {
  late final TaskController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TaskController();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        final items = _ctrl.filtered;
        return Scaffold(
          appBar: AppBar(
            title: const Text("Evaluaciones"),
            actions: [
              FilterMenuButton(value: _ctrl.filter, onChanged: _ctrl.setFilter),
            ],
          ),
          floatingActionButton: NewEvaluationFab(
            onSubmit: (title, note, due) =>
                _ctrl.add(title, note: note, due: due),
            onCreated: (ctx) => ScaffoldMessenger.of(
              ctx,
            ).showSnackBar(const SnackBar(content: Text("Evaluacion Creada"))),
          ),
          body: SafeArea(
            child: Column(
              children: [
                SearchField(onChanged: _ctrl.setQuery),
                FilterChipsRow(
                  value: _ctrl.filter,
                  onChanged: _ctrl.setFilter,
                  color: const Color.fromARGB(255, 64, 31, 253),
                ),
                const Divider(height: 1),
                Expanded(
                  child: items.isEmpty
                      ? const EmptyState()
                      : TaskListView(
                          items: items,
                          onToggle: (t, v) => _ctrl.toggle(t, v),
                          onDelete: (t) {
                            _ctrl.remove(t);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Evaluacion Eliminada"),
                              ),
                            );
                          },
                          dateFormatter: formatShortDate,
                          swipeColor: Colors.red,
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
