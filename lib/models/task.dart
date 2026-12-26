class TaskModel {
  String title;
  String description;
  bool isCompleted;
  DateTime? completedAt;

  TaskModel({
    required this.title,
    required this.description,
    this.isCompleted = false,
    this.completedAt,
  });

  //Create a toMap method to store in firebase
  Map<String, dynamic> toMap() {
    return {
      "title": title,
      'description': description,
      'isCompleted': isCompleted,
      'completedAt': completedAt?.millisecondsSinceEpoch,
    };
  }

  static TaskModel fromMap(Map<String, dynamic> task) {
    return TaskModel(
      title: task['title'],
      description: task['description'] ?? '',
      isCompleted: task['isCompleted'] ?? false,
      completedAt: task['completedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(task['completedAt'])
          : null,
    );
  }
}
