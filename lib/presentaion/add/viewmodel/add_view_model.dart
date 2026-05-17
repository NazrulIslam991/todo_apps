import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../data/repositories/todo_repo.dart';

// Provider definition
final addViewModelProvider =
    StateNotifierProvider<AddViewModel, AsyncValue<void>>((ref) {
      final todoRepository = ref.watch(todoRepositoryProvider);
      return AddViewModel(todoRepository: todoRepository);
    });

class AddViewModel extends StateNotifier<AsyncValue<void>> {
  final TodoRepository _todoRepository;

  AddViewModel({required TodoRepository todoRepository})
    : _todoRepository = todoRepository,
      super(const AsyncValue.data(null));

  Future<void> addTask({
    required String title,
    required String description,
    required String category,
    required String dueDate,
    required Function() onSuccess,
    required Function(String error) onError,
  }) async {
    state = const AsyncValue.loading();

    try {
      // Repository layer call execution
      await _todoRepository.addTodo(
        title: title,
        description: description,
        category: category,
        dueDate: dueDate,
      );

      state = const AsyncValue.data(null);
      onSuccess();
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      onError(
        e.toString().replaceAll("Exception: ", ""),
      ); // Clean error formatting
    }
  }
}
