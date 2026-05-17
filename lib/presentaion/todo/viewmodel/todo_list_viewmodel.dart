import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/todo_repo.dart';

final todoListStreamProvider =
    StreamProvider.autoDispose<QuerySnapshot<Map<String, dynamic>>>((ref) {
      final todoRepository = ref.watch(todoRepositoryProvider);
      return todoRepository.getTodosStream();
    });

class TodoListViewmodel {}
