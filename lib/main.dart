import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/task.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); // Initialize Hive database
  Hive.registerAdapter(TaskAdapter()); // Register Task model
  await Hive.openBox<Task>('tasks'); // Open a database box for storing tasks

  runApp(const ProviderScope(child: MyApp())); // Enables Riverpod globally
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
        themeMode: ThemeMode.system,
        home: const HomeScreen());
  }
}
