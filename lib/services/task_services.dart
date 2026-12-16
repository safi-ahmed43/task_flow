import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_item.dart';

class TaskService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference? _userTasksCol() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return _db.collection('users').doc(uid).collection('tasks');
  }

  Stream<List<TaskItem>> watchTasks() {
    final col = _userTasksCol();
    if (col == null) return const Stream.empty();

    return col.orderBy('dueDate').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return TaskItem.fromDoc(doc.id, data);
      }).toList();
    });
  }

  Future<void> addTask(TaskItem task) async {
    final col = _userTasksCol();
    if (col == null) return;
    await col.add(task.toMap());
  }

  Future<void> updateTask(TaskItem task) async {
    final col = _userTasksCol();
    if (col == null || task.id.isEmpty) return;
    await col.doc(task.id).update(task.toMap());
  }

  Future<void> toggleDone(TaskItem task, bool isDone) async {
    final col = _userTasksCol();
    if (col == null || task.id.isEmpty) return;
    await col.doc(task.id).update({'isDone': isDone});
  }

  Future<void> deleteTask(String taskId) async {
    final col = _userTasksCol();
    if (col == null || taskId.isEmpty) return;
    await col.doc(taskId).delete();
  }
}
