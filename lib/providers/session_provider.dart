import 'package:base_2d3d_kit/models/session_model.dart';
import 'dart:async';
import 'package:base_2d3d_kit/data/repositories/session_repository.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SessionState {
  final List<SessionModel> sessions;
  final bool isSyncing;

  SessionState({
    this.sessions = const [],
    this.isSyncing = false,
  });

  SessionState copyWith({
    List<SessionModel>? sessions,
    bool? isSyncing,
  }) {
    return SessionState(
      sessions: sessions ?? this.sessions,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }
}

class SessionNotifier extends AsyncNotifier<SessionState> {
  
  @override
  Future<SessionState> build() async {
    return _fetchSessions();
  }

  Future<SessionState> _fetchSessions() async {
    final repository = ref.read(sessionRepositoryProvider);
    final sessions = await repository.fetchSessions();
    return SessionState(sessions: sessions);
  }

  Future<void> refreshSessions() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return _fetchSessions();
    });
  }
  
  Future<void> silentSync() async {
    try {
      final repository = ref.read(sessionRepositoryProvider);
      final sessions = await repository.fetchSessions();
      state = AsyncData(SessionState(sessions: sessions));
    } catch (e) {
      debugPrint("Silent Sync Failed: $e");
    }
  }
}

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepository(ref.read(databaseProvider), ref.read(apiServiceProvider));
});

final sessionProvider = AsyncNotifierProvider<SessionNotifier, SessionState>(
  () => SessionNotifier(),
);