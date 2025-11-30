import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/app_constants.dart'; 

// Віджет, що відповідає за відображення однієї картки завдання
class TaskListItem extends StatelessWidget {
  final Map task;
  final int index;
  final Function(int) onDelete;
  final Function(int) onToggleDone;
  final Box tasksBox;

  const TaskListItem({
    super.key,
    required this.task,
    required this.index,
    required this.onDelete,
    required this.onToggleDone,
    required this.tasksBox,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDone = task['done'] as bool;
    final accent = theme.floatingActionButtonTheme.backgroundColor;
    final primaryText = theme.textTheme.bodyLarge?.color;

    final taskTextStyle = TextStyle(
      fontSize: 17,
      fontWeight: isDone ? FontWeight.normal : FontWeight.w500,
      decoration: isDone ? TextDecoration.lineThrough : null,
      decorationColor: redStrikeThrough, 
      decorationThickness: 2.0, 
      color: isDone ? Colors.grey.shade500 : primaryText,
    );

    return Dismissible(
      key: ValueKey(tasksBox.keyAt(index)), 
      direction: DismissDirection.endToStart,
      background: Container(
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete_sweep, color: Colors.white, size: 28),
      ),
      onDismissed: (_) => onDelete(index),
      
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: isDone ? 0 : theme.cardTheme.elevation,
        color: isDone 
            ? theme.cardTheme.color?.withOpacity(0.7)
            : theme.cardTheme.color,
        
        child: InkWell(
          onTap: () => onToggleDone(index),
          borderRadius: BorderRadius.circular(16),
          
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: Row(
              children: [
                // Кастомний чекбокс
                InkWell(
                  onTap: () => onToggleDone(index),
                  child: Container(
                    width: 24, height: 24,
                    decoration: BoxDecoration(
                      color: isDone ? accent : Colors.transparent,
                      border: Border.all(
                        color: isDone ? accent! : accent!.withOpacity(0.5),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: isDone
                        ? const Icon(Icons.check, size: 18, color: primaryDarkBackground) 
                        : null,
                  ),
                ),
                
                const SizedBox(width: 16),
                
                Expanded(
                  child: Text(task['text'] as String, style: taskTextStyle),
                ),
                
                
                const Icon(Icons.drag_handle, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}