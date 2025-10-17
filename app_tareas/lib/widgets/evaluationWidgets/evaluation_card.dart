import 'package:app_tareas/models/evaluation.dart';
import 'package:app_tareas/widgets/evaluationWidgets/swipe_bg.dart';
import 'package:flutter/material.dart';

class EvaluationCard extends StatelessWidget {
  const EvaluationCard({
    super.key,
    required this.evaluation,
    required this.onToggle,
    required this.onDismissed,
    required this.swipeColor,
    this.dateText,
    this.itemKey,
  });

  final Evaluation evaluation;
  final ValueChanged<bool> onToggle;
  final VoidCallback onDismissed;
  final Color swipeColor;
  final String? dateText;
  final Object? itemKey;

  @override
  Widget build(BuildContext context) {
    final k = itemKey ?? '${evaluation.title}-${evaluation.hashCode}';
    return Dismissible(
      key: ValueKey(k),
      background: SwipeBg(alineacion: Alignment.centerLeft, color: swipeColor),
      secondaryBackground: SwipeBg(
        alineacion: Alignment.centerRight,
        color: swipeColor,
      ),
      onDismissed: (_) => onDismissed(),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: CheckboxListTile(
          value: evaluation.done,
          onChanged: (v) => onToggle(v ?? false),
          title: Text(
            evaluation.title,
            style: TextStyle(
              decoration: evaluation.done ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (evaluation.note != null && evaluation.note!.isNotEmpty)
                Text(evaluation.note!),
              if (dateText != null)
                Row(
                  children: [
                    const Icon(Icons.event, size: 16),
                    const SizedBox(width: 6),
                    Text(dateText!),
                  ],
                ),
            ],
          ),
          controlAffinity: ListTileControlAffinity.leading,
          secondary: const Icon(Icons.drag_handle),
        ),
      ),
    );
  }
}
