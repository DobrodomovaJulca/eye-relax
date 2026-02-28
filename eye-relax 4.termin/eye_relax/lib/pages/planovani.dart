import 'package:flutter/material.dart';
import '../models/exercise.dart';

class SekcePlanovani extends StatelessWidget {
  final List<Cviceni> vybranaCviceni;
  final Function(Cviceni) onToggle;
  final Color textColor;

  const SekcePlanovani({
    super.key, 
    required this.vybranaCviceni, 
    required this.onToggle,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: availableExercises.length,
      itemBuilder: (context, index) {
        final ex = availableExercises[index];
        final isSelected = vybranaCviceni.contains(ex);
        return ListTile(
          title: Text(ex.name, style: TextStyle(color: textColor)),
          trailing: Icon(
            isSelected ? Icons.remove_circle : Icons.add_circle,
            color: isSelected ? Colors.red : Colors.green,
          ),
          onTap: () => onToggle(ex),
        );
      },
    );
  }
}