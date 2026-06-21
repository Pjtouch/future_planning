import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:future_planning/utils/date_utils.dart' as task_date;

class Task {
  Task({
    required this.id,
    required this.title,
    required this.date,
    this.dateTime,
    this.createdAt,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String date;
  final DateTime? dateTime;
  final DateTime? createdAt;
  final bool isCompleted;

  factory Task.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    final dateTimestamp = data['date'] as Timestamp?;
    final createdAtTimestamp = data['createdAt'] as Timestamp?;
    final parsedDate = dateTimestamp?.toDate();

    return Task(
      id: doc.id,
      title: data['title'] as String? ?? '',
      date: task_date.displayTaskDate(parsedDate),
      dateTime: parsedDate,
      createdAt: createdAtTimestamp?.toDate(),
      isCompleted: data['isCompleted'] as bool? ?? false,
    );
  }

  Task copyWith({
    String? title,
    String? date,
    DateTime? dateTime,
    DateTime? createdAt,
    bool? isCompleted,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      date: date ?? this.date,
      dateTime: dateTime ?? this.dateTime,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
