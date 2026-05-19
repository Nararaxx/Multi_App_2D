import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/data/repositories/auth_repository.dart';
import 'package:base_2d3d_kit/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStatus { authenticated, unauthenticated, initial }

class AuthState {
  final AuthStatus status;
  final String? accessToken;
  final String? refreshToken;
  final UserModel? user;

  AuthState({
    required this.status,
    this.accessToken,
    this.refreshToken,
    this.user,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? accessToken,
    String? refreshToken,
    UserModel? user,
  }) {
    return AuthState(
      status: status ?? this.status,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      user: user ?? this.user,
    );
  }
}

class AuthNotifier extends AsyncNotifier<AuthState> {
  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  @override
  Future<AuthState> build() async {
    final access = LocalStorage.getAccessToken();
    final refresh = LocalStorage.getRefreshToken();
    if (access != null && refresh != null) {
      try {
        // Token ရှိရင် User Profile လှမ်းယူမယ်
        final user = await ref.read(authRepositoryProvider).fetchProfile();
        return AuthState(
          status: AuthStatus.authenticated,
          accessToken: access,
          refreshToken: refresh,
          user: user,
        );
      } catch (e) {
        await LocalStorage.clearAuth();
        return AuthState(status: AuthStatus.unauthenticated);
      }
    }
    return AuthState(status: AuthStatus.unauthenticated);
  }

  Future<UserModel?> fetchAndSetProfile() async {
    try {
      final user = await ref.read(authRepositoryProvider).fetchProfile();
      state = AsyncData(
        AuthState(
          status: AuthStatus.authenticated,
          accessToken: LocalStorage.getAccessToken(),
          refreshToken: LocalStorage.getRefreshToken(),
          user: user,
        ),
      );
      return user;
    } catch (e) {
      debugPrint("Fetch Profile Error: $e");
      return null;
    }
  }

  Future<void> login(String email, String password) async {
    state = const AsyncLoading();
    try {
      final tokens = await ref
          .read(authRepositoryProvider)
          .login(email, password);

      final access = tokens['access']!;
      final refresh = tokens['refresh']!;

      await LocalStorage.saveTokens(access, refresh);

      final user = await fetchAndSetProfile();

      state = AsyncData(
        AuthState(
          status: AuthStatus.authenticated,
          accessToken: access,
          refreshToken: refresh,
          user: user,
        ),
      );
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  Future<void> register(
    String username,
    String password,
    String confirmPassword,
    String phoneNumber,
    String? invitationCode,
  ) async {
    state = const AsyncLoading();
    try {
      final tokens = await ref
          .read(authRepositoryProvider)
          .register(
            username,
            password,
            confirmPassword,
            phoneNumber,
            invitationCode,
          );

      final access = tokens['access']!;
      final refresh = tokens['refresh']!;

      await LocalStorage.saveTokens(access, refresh);

      final user = await fetchAndSetProfile();

      state = AsyncData(
        AuthState(
          status: AuthStatus.authenticated,
          accessToken: access,
          refreshToken: refresh,
          user: user,
        ),
      );
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  Future<void> updateProfile({
    required String username,
    required String phoneNumber,
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    state = const AsyncLoading();
    try {
      await ref
          .read(authRepositoryProvider)
          .updateProfile(
            username,
            phoneNumber,
            oldPassword,
            newPassword,
            confirmPassword,
          );

      final savedCreds = LocalStorage.getCredentials();
      if (savedCreds['email'] != null && savedCreds['password'] != null) {
        await LocalStorage.saveCredentials(username, newPassword);
      }

      // 4. Refresh user profile data
      final user = await fetchAndSetProfile();

      state = AsyncData(
        AuthState(
          status: AuthStatus.authenticated,
          accessToken: LocalStorage.getAccessToken(),
          refreshToken: LocalStorage.getRefreshToken(),
          user: user,
        ),
      );
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    await LocalStorage.clearAuth();
    state = AsyncData(
      AuthState(
        status: AuthStatus.unauthenticated,
        user: null,
        accessToken: null,
        refreshToken: null,
      ),
    );
  }
}

final authProvider = AsyncNotifierProvider<AuthNotifier, AuthState>(
  () => AuthNotifier(),
);
