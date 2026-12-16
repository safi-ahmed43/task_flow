import 'package:cloud_firestore/cloud_firestore.dart';

class TaskItem {
  final String id;
  final String title;
  final String note;
  final DateTime dueDate;
  final String priority; // Low, Medium, High
  final bool isDone;

  TaskItem({
    required this.id,
    required this.title,
    required this.note,
    required this.dueDate,
    required this.priority,
    this.isDone = false,
  });

  TaskItem copyWith({
    String? id,
    String? title,
    String? note,
    DateTime? dueDate,
    String? priority,
    bool? isDone,
  }) {
    return TaskItem(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      isDone: isDone ?? this.isDone,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'note': note,
      'dueDate': Timestamp.fromDate(dueDate),
      'priority': priority,
      'isDone': isDone,
    };
  }

  factory TaskItem.fromDoc(String id, Map<String, dynamic> data) {
    final rawDate = data['dueDate'];
    DateTime parsedDate;
    if (rawDate is Timestamp) {
      parsedDate = rawDate.toDate();
    } else if (rawDate is DateTime) {
      parsedDate = rawDate;
    } else {
      parsedDate = DateTime.now();
    }

    return TaskItem(
      id: id,
      title: (data['title'] ?? '').toString(),
      note: (data['note'] ?? '').toString(),
      dueDate: parsedDate,
      priority: (data['priority'] ?? 'Medium').toString(),
      isDone: data['isDone'] == true,
    );
  }
}
