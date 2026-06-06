/// TaskModel — domain object representing a single task in Realtime Database.
class TaskModel {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final int createdAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    this.isCompleted = false,
    this.createdAt = 0,
  });

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'isCompleted': isCompleted,
        'createdAt': createdAt,
      };

  factory TaskModel.fromMap(String id, Map<String, dynamic> map) {
    return TaskModel(
      id: id,
      title: (map['title'] ?? '') as String,
      description: (map['description'] ?? '') as String,
      isCompleted: (map['isCompleted'] ?? false) as bool,
      createdAt: (map['createdAt'] ?? 0) as int,
    );
  }

  TaskModel copyWith({String? title, String? description, bool? isCompleted}) {
    return TaskModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
    );
  }
}
