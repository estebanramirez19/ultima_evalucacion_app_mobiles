import 'package:app_tareas/models/evaluation.dart';
import 'package:flutter/material.dart';

class FilterMenuButton extends StatelessWidget {
  const FilterMenuButton({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final EvaluationFilter value;
  final ValueChanged<EvaluationFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<EvaluationFilter>(
      tooltip: "Filtro",
      initialValue: value,
      onSelected: onChanged,
      itemBuilder: (_) => const [
        PopupMenuItem(value: EvaluationFilter.all, child: Text("Todas")),
        PopupMenuItem(value: EvaluationFilter.all, child: Text("Pendientes")),
        PopupMenuItem(value: EvaluationFilter.all, child: Text("Vencidas")),
        PopupMenuItem(value: EvaluationFilter.all, child: Text("Completas")),
      ],
      icon: const Icon(Icons.filter_list),
    );
  }
}
