import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../sources/remote/auth_remote_sources.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(authRemoteServices: AuthRemoteServices());
});

class AuthRepository {
  final AuthRemoteServices _authRemoteServices;

  AuthRepository({required AuthRemoteServices authRemoteServices})
    : _authRemoteServices = authRemoteServices;

  /// *********************** signup repo ***********************
  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String name,
  }) {
    return _authRemoteServices.signUpWithEmailAndPassword(
      email: email,
      password: password,
      name: name,
    );
  }

  ///*********************** sign in repo ***********************
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return _authRemoteServices.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  /// *********************** reset password repo ***********************
  Future<void> resetPassword({required String email}) {
    return _authRemoteServices.sendPasswordResetEmail(email: email);
  }
}
