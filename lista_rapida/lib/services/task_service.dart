import '../models/task_model.dart';

class TaskService {
  final List<Task> _tasks = [];

  List<Task> getTasks() {
    return _tasks;
  }

  void addTask(Task task) {
    _tasks.add(task);
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
  }

  void toggleTask(int index) {
    _tasks[index].completed = !_tasks[index].completed;
  }
}
