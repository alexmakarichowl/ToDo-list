import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app_constants.dart';
import 'core/app_themes.dart';
import 'features/notes/notes_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Ініціалізація Hive та SharedPreferences
  await Hive.initFlutter();
  await Hive.openBox<Map>('tasks'); 

  final prefs = await SharedPreferences.getInstance();
  isDarkNotifier.value = prefs.getBool('isDark') ?? true;

  runApp(const MyApp());
}

// --- КОРЕНЕВИЙ ВІДЖЕТ ---

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkNotifier,
      builder: (context, isDark, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Task Vault', 
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          theme: buildLightTheme(),
          darkTheme: buildDarkTheme(),
          home: const NotesPage(),
        );
      },
    );
  }
}