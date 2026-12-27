import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  String? uid;
  DocumentReference? ref;
  String title;
  String description;
  bool isCompleted;
  DateTime? completedAt;
  String? imageUrl;

  TaskModel({
    required this.title,
    required this.description,
    this.isCompleted = false,
    this.completedAt,
    this.ref,
    this.uid,
    this.imageUrl
  });

  //Create a toMap method to store in firebase
  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "title": title,
      'imageUrl': imageUrl,
      'description': description,
      'isCompleted': isCompleted,
      'completedAt': completedAt?.millisecondsSinceEpoch,
    };
  }

  static TaskModel fromMap(Map<String, dynamic> task, DocumentReference ref) {
    return TaskModel(
      uid: task['uid'],
      ref : ref,
      imageUrl: task['imageUrl'],
      title: task['title'],
      description: task['description'] ?? '',
      isCompleted: task['isCompleted'] ?? false,
      completedAt: task['completedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(task['completedAt'])
          : null,
    );
  }
}
