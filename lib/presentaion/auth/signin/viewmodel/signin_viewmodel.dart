import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../data/repositories/auth_repositories.dart';

// ViewModel Provider
final signinViewModelProvider =
    StateNotifierProvider<SigninViewModel, AsyncValue<void>>((ref) {
      final authRepository = ref.watch(authRepositoryProvider);
      return SigninViewModel(authRepository: authRepository);
    });

class SigninViewModel extends StateNotifier<AsyncValue<void>> {
  final AuthRepository _authRepository;

  SigninViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(const AsyncValue.data(null));

  /// sign in function
  Future<void> signIn({
    required String email,
    required String password,
    required Function() onSuccess,
    required Function(String error) onError,
  }) async {
    state = const AsyncValue.loading();

    try {
      await _authRepository.signIn(email: email, password: password);
      state = const AsyncValue.data(null);
      onSuccess();
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      onError(e.toString());
    }
  }
}
