import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../data/repositories/auth_repositories.dart';

// ViewModel Provider
final forgotPasswordViewModelProvider =
    StateNotifierProvider<ForgotPasswordViewModel, AsyncValue<void>>((ref) {
      final authRepository = ref.watch(authRepositoryProvider);
      return ForgotPasswordViewModel(authRepository: authRepository);
    });

class ForgotPasswordViewModel extends StateNotifier<AsyncValue<void>> {
  final AuthRepository _authRepository;

  ForgotPasswordViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(const AsyncValue.data(null));

  /// reset password function
  Future<void> sendResetEmail({
    required String email,
    required Function() onSuccess,
    required Function(String error) onError,
  }) async {
    state = const AsyncValue.loading();

    try {
      await _authRepository.resetPassword(email: email);
      state = const AsyncValue.data(null);
      onSuccess();
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
      onError(e.toString());
    }
  }
}
