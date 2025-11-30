import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/app_constants.dart';
import 'widgets/task_list_item.dart';
import 'widgets/add_task_dialog.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  final tasksBox = Hive.box<Map<dynamic, dynamic>>('tasks'); 
  final controller = TextEditingController();

  // --- ЛОГІКА КЕРУВАННЯ ЗАВДАННЯМИ ---

  void _addTask(String text) {
    if (text.trim().isEmpty) return;
    tasksBox.add({"text": text.trim(), "done": false});
    controller.clear();
    Navigator.pop(context);
  }

  void _toggleDone(int index) {
    final task = tasksBox.getAt(index)!;
    final newTask = Map<String, dynamic>.from(task);
    newTask['done'] = !newTask['done'];
    tasksBox.putAt(index, newTask);
  }

  void _deleteTask(int index) {
    tasksBox.deleteAt(index);
  }

  // --- ЛОГІКА ТЕМИ ---

  void _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkNotifier.value = !isDarkNotifier.value;
    await prefs.setBool('isDark', isDarkNotifier.value);
  }

  // --- ВІДОБРАЖЕННЯ ---

  @override
  Widget build(BuildContext context) {
    final accentColor = Theme.of(context).floatingActionButtonTheme.backgroundColor;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Сховище Завдань"), 
        actions: [
          IconButton(
            icon: Icon(isDarkNotifier.value ? Icons.light_mode : Icons.dark_mode),
            onPressed: _toggleTheme,
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: tasksBox.listenable(),
        builder: (context, Box<Map<dynamic, dynamic>> box, _) {
          if (box.isEmpty) {
            // Стан порожнього списку
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline, size: 64, color: accentColor?.withOpacity(0.5)),
                  const SizedBox(height: 16),
                  Text(
                    "Немає жодного завдання.\nДодайте перше!", 
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                  ),
                ],
              ),
            );
          }
          
          
          return ReorderableListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: box.length,
            onReorder: (oldIndex, newIndex) {
              if (newIndex > oldIndex) newIndex -= 1;
              final item = box.getAt(oldIndex)!;
              final item2 = box.getAt(newIndex)!;
              
              tasksBox.putAt(oldIndex, item2); 
              tasksBox.putAt(newIndex, item); 
            },
            itemBuilder: (context, index) {
              final task = box.getAt(index);
              if (task == null) return const SizedBox.shrink();

              
              return TaskListItem(
                key: ValueKey(box.keyAt(index)), 
                task: task, 
                index: index, 
                onDelete: _deleteTask,
                onToggleDone: _toggleDone,
                tasksBox: tasksBox,
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAnimatedAddTaskDialog(context, controller, _addTask),
        child: const Icon(Icons.add),
      ),
    );
  }
}