import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../models/task.dart';

final taskProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  return TaskNotifier();
});

class TaskNotifier extends StateNotifier<List<Task>> {
  TaskNotifier() : super([]) {
    loadTasks();
  }

  final Box<Task> _taskBox = Hive.box<Task>('tasks');

  void loadTasks() {
    state = _taskBox.values.toList();
  }

  void addTask(Task task) {
    _taskBox.add(task);
    state = [...state, task]; // Update UI
  }

  void toggleTaskStatus(int index) {
    Task updatedTask = state[index];
    updatedTask.isCompleted = !updatedTask.isCompleted;
    _taskBox.putAt(index, updatedTask);
    state = [...state];
  }

  void deleteTask(int index) {
    _taskBox.deleteAt(index);
    state = [...state]..removeAt(index);

    void updateTask(int index, String newTitle, String newDescription) {
      Task updatedTask = state[index];
      updatedTask.title = newTitle;
      updatedTask.description = newDescription;
      _taskBox.putAt(index, updatedTask); // Save changes in Hive
      state = [...state]; // Update UI
    }

  }
}
