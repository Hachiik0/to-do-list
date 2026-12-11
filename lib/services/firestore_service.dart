import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/task.dart';

class FirestoreService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _tasksRef {
    final user = _auth.currentUser;
    if (user == null) {
      throw StateError('Pengguna belum login.');
    }
    return _firestore.collection('users').doc(user.uid).collection('tasks');
  }

  Future<void> addTask(String title) {
    return _tasksRef.add({
      'title': title,
      'isDone': false,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  Stream<List<Task>> getTasks() {
    return _tasksRef
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Task.fromDoc).toList());
  }

  Future<void> toggleDone(String id, bool value) {
    return _tasksRef.doc(id).update({'isDone': value});
  }

  Future<void> editTitle(String id, String title) {
    return _tasksRef.doc(id).update({'title': title});
  }

  Future<void> deleteTask(String id) {
    return _tasksRef.doc(id).delete();
  }
}
