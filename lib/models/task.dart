import 'package:hive/hive.dart';

part 'task.g.dart'; // Auto-generated file for Hive

@HiveType(typeId: 0) // Unique ID for the model
class Task {
  @HiveField(0) // Defines a field in the Hive database
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  bool isCompleted;

  Task({
    required this.title,
    required this.description,
    this.isCompleted = false,
  });
}
