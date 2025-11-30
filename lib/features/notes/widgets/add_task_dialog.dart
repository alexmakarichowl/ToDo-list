import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


class AddTaskDialog extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onAdd;

  const AddTaskDialog({
    super.key,
    required this.controller,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.floatingActionButtonTheme.backgroundColor;
    final primaryText = theme.textTheme.bodyLarge?.color;

    SchedulerBinding.instance.addPostFrameCallback((_) => controller.clear());
    
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.edit_note, color: accent, size: 28),
                    const SizedBox(width: 10),
                    Text("Нове завдання", style: theme.textTheme.titleLarge),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            TextField(
              controller: controller,
              autofocus: true,
              style: TextStyle(color: primaryText, fontSize: 16),
              onSubmitted: onAdd, // Викликаємо зовнішню функцію
              decoration: InputDecoration(
                hintText: "Введи текст...",
                hintStyle: TextStyle(color: primaryText?.withOpacity(0.6)),
                contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade400)),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: accent!, width: 2)),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Скасувати", style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: () => onAdd(controller.text), // Викликаємо зовнішню функцію
                  icon: const Icon(Icons.add_task),
                  label: const Text("Додати"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: theme.floatingActionButtonTheme.foregroundColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


void showAnimatedAddTaskDialog(BuildContext context, TextEditingController controller, Function(String) onAdd) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return Center(
          child: ScaleTransition( 
            scale: CurvedAnimation(parent: anim1, curve: Curves.easeOutBack),
            child: AddTaskDialog(controller: controller, onAdd: onAdd),
          ),
        );
      },
    );
}