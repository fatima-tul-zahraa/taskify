import 'package:firebase_database/firebase_database.dart';
import '../models/task_model.dart';

/// DatabaseService — CRUD operations against Firebase Realtime Database.
/// Data is stored under: /tasks/{userId}/{taskId}
class DatabaseService {
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  DatabaseReference _userTasksRef(String userId) =>
      _db.ref('tasks').child(userId);

  /// CREATE
  Future<void> addTask(String userId, TaskModel task) async {
    final ref = _userTasksRef(userId).push();
    await ref.set({
      'title': task.title,
      'description': task.description,
      'isCompleted': task.isCompleted,
      'createdAt': DateTime.now().millisecondsSinceEpoch,
    });
  }

  /// READ: realtime stream of tasks for the given user.
  Stream<List<TaskModel>> getTasks(String userId) {
    return _userTasksRef(userId).onValue.map((event) {
      final data = event.snapshot.value;
      if (data == null) return <TaskModel>[];

      final map = Map<String, dynamic>.from(data as Map);
      final tasks = map.entries.map((entry) {
        final taskMap = Map<String, dynamic>.from(entry.value as Map);
        return TaskModel.fromMap(entry.key, taskMap);
      }).toList();

      tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return tasks;
    });
  }

  /// UPDATE
  Future<void> updateTask(String userId, TaskModel task) {
    return _userTasksRef(userId).child(task.id).update({
      'title': task.title,
      'description': task.description,
      'isCompleted': task.isCompleted,
    });
  }

  /// DELETE
  Future<void> deleteTask(String userId, String taskId) {
    return _userTasksRef(userId).child(taskId).remove();
  }

  /// Toggle complete state quickly.
  Future<void> toggleComplete(String userId, TaskModel task) {
    return _userTasksRef(userId)
        .child(task.id)
        .update({'isCompleted': !task.isCompleted});
  }
}
