import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../sources/remote/todo_remote_services.dart';

final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  return TodoRepository(todoRemoteServices: TodoRemoteServices());
});

class TodoRepository {
  final TodoRemoteServices _todoRemoteServices;

  TodoRepository({required TodoRemoteServices todoRemoteServices})
    : _todoRemoteServices = todoRemoteServices;

  Future<void> addTodo({
    required String title,
    required String description,
    required String category,
    required String dueDate,
  }) {
    return _todoRemoteServices.createTodo(
      title: title,
      description: description,
      category: category,
      dueDate: dueDate,
    );
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getTodosStream() {
    return _todoRemoteServices.getTodosStream();
  }

  Future<void> toggleTodoStatus(String docId, bool currentStatus) {
    return _todoRemoteServices.toggleTodoStatus(docId, currentStatus);
  }

  Future<void> deleteTodo(String docId) {
    return _todoRemoteServices.deleteTodo(docId);
  }
}
