import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/task_model.dart';
import '../services/database_service.dart';

/// TaskProvider — owns task list state and exposes CRUD methods.
class TaskProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService();

  List<TaskModel> _tasks = [];
  bool _isLoading = false;
  String? _error;
  StreamSubscription<List<TaskModel>>? _sub;

  List<TaskModel> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get completedCount => _tasks.where((t) => t.isCompleted).length;
  int get pendingCount => _tasks.length - completedCount;

  /// Start listening to realtime DB updates for the logged-in user.
  void loadTasks(String userId) {
    _isLoading = true;
    notifyListeners();

    _sub?.cancel();
    _sub = _db.getTasks(userId).listen(
      (list) {
        _tasks = list;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (e) {
        _error = e.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<void> addTask(String userId, String title, String description) async {
    try {
      await _db.addTask(
        userId,
        TaskModel(id: '', title: title, description: description),
      );
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> updateTask(String userId, TaskModel task) async {
    try {
      await _db.updateTask(userId, task);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteTask(String userId, String taskId) async {
    try {
      await _db.deleteTask(userId, taskId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> toggleComplete(String userId, TaskModel task) async {
    try {
      await _db.toggleComplete(userId, task);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void clear() {
    _sub?.cancel();
    _tasks = [];
    notifyListeners();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
