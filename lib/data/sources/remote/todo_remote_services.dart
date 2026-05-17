import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TodoRemoteServices {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// ************************ create to do ************************
  Future<void> createTodo({
    required String title,
    required String description,
    required String category,
    required String dueDate,
  }) async {
    try {
      final String? userId = _auth.currentUser?.uid;

      if (userId == null) {
        throw Exception("User not authenticated. Please sign in again.");
      }

      await _firestore.collection('todos').add({
        'userId': userId,
        'title': title,
        'description': description,
        'category': category,
        'dueDate': dueDate,
        'isCompleted': false,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } on FirebaseException catch (e) {
      throw Exception(e.message ?? "Failed to save task to cloud.");
    } catch (e) {
      throw Exception("An unexpected error occurred: ${e.toString()}");
    }
  }

  /// ************************ get to do list ************************
  Stream<QuerySnapshot<Map<String, dynamic>>> getTodosStream() {
    final String? userId = _auth.currentUser?.uid;
    if (userId == null) {
      throw Exception("User not logged in.");
    }

    return _firestore
        .collection('todos')
        .where('userId', isEqualTo: userId)
        .snapshots();
  }

  /// ************************ toggle status update ************************
  Future<void> toggleTodoStatus(String docId, bool currentStatus) async {
    try {
      await _firestore.collection('todos').doc(docId).update({
        'isCompleted': !currentStatus,
      });
    } catch (e) {
      throw Exception("Failed to update task status.");
    }
  }

  /// ************************ delete to do  ************************
  Future<void> deleteTodo(String docId) async {
    try {
      await _firestore.collection('todos').doc(docId).delete();
    } catch (e) {
      throw Exception("Failed to delete task.");
    }
  }
}
