import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../data/repositories/auth_repositories.dart';

// ViewModel Provider
final signupViewModelProvider =
    StateNotifierProvider<SignupViewModel, AsyncValue<void>>((ref) {
      final authRepository = ref.watch(authRepositoryProvider);
      return SignupViewModel(authRepository: authRepository);
    });

class SignupViewModel extends StateNotifier<AsyncValue<void>> {
  final AuthRepository _authRepository;

  SignupViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(const AsyncValue.data(null));

  /// signUp function
  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required Function() onSuccess,
    required Function(String error) onError,
  }) async {
    state = const AsyncValue.loading();

    try {
      await _authRepository.signUp(
        email: email,
        password: password,
        name: name,
      );

      state = const AsyncValue.data(null);
      onSuccess();
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      onError(e.toString());
    }
  }
}
