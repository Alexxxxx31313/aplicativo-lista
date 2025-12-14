import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskController {
  final TaskService _service = TaskService();

  List<Task> get tasks => _service.getTasks();

  String? addTask(String text) {
    if (text.trim().isEmpty) {
      return 'Digite uma tarefa válida';
    }

    _service.addTask(Task(title: text));
    return null;
  }

  void removeTask(int index) {
    _service.removeTask(index);
  }

  void toggleTask(int index) {
    _service.toggleTask(index);
  }
}
