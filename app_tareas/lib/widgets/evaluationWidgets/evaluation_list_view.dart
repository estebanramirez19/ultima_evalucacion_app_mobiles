import 'package:app_tareas/models/evaluation.dart';
import 'package:app_tareas/widgets/evaluationWidgets/evaluation_card.dart';
import 'package:flutter/material.dart';

class TaskListView extends StatelessWidget {
  const TaskListView({
    super.key,
    required this.items,
    required this.onToggle,
    required this.onDelete,
    required this.dateFormatter,
    required this.swipeColor,
    this.empty,
    this.itemKeyOf,
  });

  final List<Evaluation> items;
  final void Function(Evaluation evaluation, bool done) onToggle;
  final void Function(Evaluation evaluation) onDelete;
  final String Function(DateTime) dateFormatter;
  final Color swipeColor;

  final Widget? empty;

  final Object? Function(Evaluation evaluation)? itemKeyOf;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return empty ?? const SizedBox.shrink();

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 96),
      separatorBuilder: (_, _) => const SizedBox(height: 4),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final task = items[i];
        return EvaluationCard(
          evaluation: task,
          itemKey: itemKeyOf?.call(task),
          dateText: task.due != null ? dateFormatter(task.due!) : null,
          onToggle: (v) => onToggle(task, v),
          onDismissed: () => onDelete(task),
          swipeColor: swipeColor,
        );
      },
    );
  }
}
