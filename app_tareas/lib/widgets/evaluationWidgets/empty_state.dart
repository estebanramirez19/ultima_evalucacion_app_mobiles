import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.checklist_rtl, size: 64, color: Colors.red),
            SizedBox(height: 12),
            Text(
              "No Hay Evaluaciones Agregadas",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8),
            Text(
              "Crea tu primera Evaluacion presionando el botón +",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
