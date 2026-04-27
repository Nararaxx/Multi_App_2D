import 'package:billion_mobile/core/storage/local_storage.dart';
import 'package:billion_mobile/data/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStatus { authenticated, unauthenticated, initial }

class AuthState {
  final AuthStatus status;
  final String? token;

  AuthState({required this.status, this.token});
}

class AuthNotifier extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    final token = LocalStorage.getToken();
    if (token != null) {
      return AuthState(status: AuthStatus.authenticated, token: token);
    }
    return AuthState(status: AuthStatus.unauthenticated);
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    try {
      final token = await ref
          .read(authRepositoryProvider)
          .login(email, password);
      await LocalStorage.saveToken(token);
      state = AsyncData(
        AuthState(status: AuthStatus.authenticated, token: token),
      );
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  Future<void> logout() async {
    await LocalStorage.clearAuth();
    state = AsyncData(AuthState(status: AuthStatus.unauthenticated));
  }
}

final authProvider = AsyncNotifierProvider<AuthNotifier, AuthState>(
  () => AuthNotifier(),
);
