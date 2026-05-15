import 'package:base_2d3d_kit/data/repositories/config_repository.dart';
import 'package:base_2d3d_kit/models/app_config_model.dart';
import 'package:base_2d3d_kit/providers/database_provider.dart';
import 'package:base_2d3d_kit/services/api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ConfigState {
  final AppConfigModel? config;
  final bool isSyncing;

  ConfigState({
    this.config,
    this.isSyncing = false,
  });

  ConfigState copyWith({
    AppConfigModel? config,
    bool? isSyncing,
  }) {
    return ConfigState(
      config: config ?? this.config,
      isSyncing: isSyncing ?? this.isSyncing,
    );
  }
}

final configRepositoryProvider = Provider<ConfigRepository>((ref) {
  return ConfigRepository(
    ref.read(databaseProvider), 
    ref.read(apiServiceProvider),
  );
});

class ConfigNotifier extends AsyncNotifier<ConfigState> {
  
  @override
  Future<ConfigState> build() async {
    return _fetchConfig();
  }

  Future<ConfigState> _fetchConfig() async {
    final repository = ref.read(configRepositoryProvider);
    final config = await repository.fetchConfig();
    return ConfigState(config: config);
  }

  Future<void> refreshConfig() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return _fetchConfig();
    });
  }
  
  Future<void> silentSyncConfig() async {
    try {
      final repository = ref.read(configRepositoryProvider);
      final config = await repository.fetchConfig();
      state = AsyncData(ConfigState(config: config));
    } catch (e) {
      debugPrint("Config Silent Sync Failed: $e");
    }
  }
}

final configProvider = AsyncNotifierProvider<ConfigNotifier, ConfigState>(
  () => ConfigNotifier(),
);