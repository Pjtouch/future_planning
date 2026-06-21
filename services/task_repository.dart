import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:future_planning/models/task.dart';
import 'package:future_planning/services/firestore_service.dart';

class TaskRepository {
  TaskRepository({
    FirebaseFirestore? firestore,
    required this.userId,
  }) : _firestore = firestore ?? getFirestoreInstance();

  final FirebaseFirestore _firestore;
  final String userId;

  CollectionReference<Map<String, dynamic>> get _tasksRef =>
      _firestore.collection('tasks');

  Stream<List<Task>> watchTasks() {
    return _tasksRef.where('userId', isEqualTo: userId).snapshots().map(
      (snapshot) {
        final tasks = snapshot.docs.map(Task.fromFirestore).toList();
        tasks.sort((a, b) {
          if (a.isCompleted != b.isCompleted) {
            return a.isCompleted ? 1 : -1;
          }
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        });
        return tasks;
      },
    );
  }

  Future<void> addTask({
    required String title,
    DateTime? date,
  }) {
    return _tasksRef.add({
      'userId': userId,
      'title': title,
      'date': date != null ? Timestamp.fromDate(date) : null,
      'isCompleted': false,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateTask(Task task) {
    return _tasksRef.doc(task.id).update({
      'title': task.title,
      'date': task.dateTime != null
          ? Timestamp.fromDate(task.dateTime!)
          : null,
      'isCompleted': task.isCompleted,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> toggleComplete(Task task) {
    return _tasksRef.doc(task.id).update({
      'isCompleted': !task.isCompleted,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteTask(String taskId) {
    return _tasksRef.doc(taskId).delete();
  }
}
