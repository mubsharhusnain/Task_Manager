import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class DatabaseService {
  final CollectionReference taskCollection = FirebaseFirestore.instance.collection('tasks');

  Future addTask(String title, String desc, DateTime? date) async {
    return await taskCollection.add({
      'title': title,
      'description': desc,
      'dueDate': date,
      'isCompleted': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future updateTask(String id, String title, String desc, bool status) async {
    return await taskCollection.doc(id).update({
      'title': title,
      'description': desc,
      'isCompleted': status,
    });
  }

  Future deleteTask(String id) async {
    return await taskCollection.doc(id).delete();
  }

  Stream<List<TaskModel>> get tasks {
    return taskCollection.orderBy('createdAt', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return TaskModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }
}